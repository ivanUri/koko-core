"""Offline aggregate evaluation of ordinary ONNX image classifiers."""
from __future__ import annotations

import argparse
import csv
import json
import math
import platform
import statistics
import threading
import time
from pathlib import Path

MAX_IMAGE_PIXELS = 40_000_000


def positive(value: str) -> int:
    number = int(value)
    if number < 1:
        raise argparse.ArgumentTypeError("must be >= 1")
    return number


def nonnegative(value: str) -> int:
    number = int(value)
    if number < 0:
        raise argparse.ArgumentTypeError("must be >= 0")
    return number


def percentile(values: list[float], p: float) -> float:
    ordered = sorted(values)
    index = (len(ordered) - 1) * p / 100
    low, high = math.floor(index), math.ceil(index)
    return ordered[low] + (ordered[high] - ordered[low]) * (index - low)


def latency(values: list[float]) -> dict:
    if not values:
        raise ValueError("no measurements")
    return {
        "count": len(values),
        "mean_ms": statistics.fmean(values),
        "min_ms": min(values),
        "p50_ms": percentile(values, 50),
        "p95_ms": percentile(values, 95),
        "p99_ms": percentile(values, 99),
        "max_ms": max(values),
    }


def load_dataset(manifest: Path, root: Path) -> list[tuple[Path, int]]:
    root = root.resolve(strict=True)
    rows = []
    seen = set()
    with manifest.open(encoding="utf-8-sig", newline="") as handle:
        reader = csv.DictReader(handle)
        if not {"image", "label"}.issubset(reader.fieldnames or []):
            raise ValueError("CSV requires image,label columns")
        for line, row in enumerate(reader, 2):
            relative = Path(row["image"])
            if relative.is_absolute():
                raise ValueError(f"line {line}: image path must be relative")
            image = (root / relative).resolve(strict=True)
            if not image.is_relative_to(root) or not image.is_file():
                raise ValueError(f"line {line}: invalid image path")
            if image in seen:
                raise ValueError(f"line {line}: duplicate image")
            seen.add(image)
            label = int(row["label"])
            if label < 0:
                raise ValueError(f"line {line}: label must be zero-based")
            rows.append((image, label))
    if not rows:
        raise ValueError("dataset is empty")
    return rows


class MemoryMonitor:
    def __init__(self, process, interval: float = 0.01):
        self.process = process
        self.interval = interval
        self.stop = threading.Event()
        self.peak = process.memory_info().rss
        self.thread = threading.Thread(target=self._sample, daemon=True)

    def _sample(self):
        while not self.stop.wait(self.interval):
            self.peak = max(self.peak, self.process.memory_info().rss)

    def __enter__(self):
        self.thread.start()
        return self

    def __exit__(self, *_):
        self.stop.set()
        self.thread.join()
        self.peak = max(self.peak, self.process.memory_info().rss)


def validate_model(session, args):
    inputs = session.get_inputs()
    outputs = session.get_outputs()
    if len(inputs) != 1 or len(outputs) != 1:
        raise ValueError("expected one image input and one classification output")
    inp, out = inputs[0], outputs[0]
    if inp.type != "tensor(float)" or len(inp.shape) != 4:
        raise ValueError("expected rank-4 float32 image input")
    expected = [1, 3, args.height, args.width] if args.layout == "NCHW" else [1, args.height, args.width, 3]
    for actual, wanted in zip(inp.shape, expected):
        if isinstance(actual, int) and actual != wanted:
            raise ValueError(f"input shape {inp.shape} conflicts with {expected}")
    if len(out.shape) not in (1, 2):
        raise ValueError("expected classifier output [classes] or [1, classes]")
    if len(out.shape) == 2 and isinstance(out.shape[0], int) and out.shape[0] != 1:
        raise ValueError("expected classifier batch size 1")
    return inp.name, out.name


def preprocess(path, args, np, Image):
    with Image.open(path) as image:
        if image.width * image.height > MAX_IMAGE_PIXELS:
            raise ValueError("image exceeds pixel limit")
        image = image.convert("RGB").resize((args.width, args.height), Image.Resampling.BILINEAR)
        array = np.asarray(image, dtype=np.float32) / np.float32(255)
    mean = np.array(args.mean, dtype=np.float32)
    std = np.array(args.std, dtype=np.float32)
    array = (array - mean) / std
    if args.layout == "NCHW":
        array = array.transpose(2, 0, 1)
    return np.ascontiguousarray(array[None, ...], dtype=np.float32)


def run(args):
    import numpy as np
    import onnxruntime as ort
    import psutil
    from PIL import Image

    if any(not math.isfinite(v) for v in args.mean + args.std) or any(v <= 0 for v in args.std):
        raise ValueError("normalization must be finite and std positive")
    if args.width * args.height > MAX_IMAGE_PIXELS:
        raise ValueError("input size exceeds pixel limit")
    dataset = load_dataset(args.dataset, args.image_root)
    process = psutil.Process()
    baseline_rss = process.memory_info().rss
    options = ort.SessionOptions()
    options.intra_op_num_threads = args.threads
    options.inter_op_num_threads = 1
    options.execution_mode = ort.ExecutionMode.ORT_SEQUENTIAL
    options.graph_optimization_level = ort.GraphOptimizationLevel.ORT_ENABLE_ALL

    inference_ms, preprocess_ms, end_to_end_ms = [], [], []
    correct1 = correct5 = classes = 0
    per_class = {}

    with MemoryMonitor(process) as all_memory:
        started = time.perf_counter()
        session = ort.InferenceSession(str(args.model), sess_options=options, providers=["CPUExecutionProvider"])
        load_ms = (time.perf_counter() - started) * 1000
        input_name, output_name = validate_model(session, args)
        loaded_rss = process.memory_info().rss
        warm_started = time.perf_counter()
        if args.warmup:
            warm_tensor = preprocess(dataset[0][0], args, np, Image)
            for _ in range(args.warmup):
                session.run([output_name], {input_name: warm_tensor})
            del warm_tensor
        warmup_ms = (time.perf_counter() - warm_started) * 1000
        with MemoryMonitor(process) as measured_memory:
            cpu_start = process.cpu_times()
            wall_start = time.perf_counter()
            for repeat in range(args.repeats):
                for path, label in dataset:
                    start = time.perf_counter_ns()
                    tensor = preprocess(path, args, np, Image)
                    after_preprocess = time.perf_counter_ns()
                    raw = session.run([output_name], {input_name: tensor})[0]
                    after_inference = time.perf_counter_ns()
                    preprocess_ms.append((after_preprocess - start) / 1e6)
                    inference_ms.append((after_inference - after_preprocess) / 1e6)
                    if raw.ndim == 2 and raw.shape[0] == 1:
                        raw = raw[0]
                    if raw.ndim != 1 or raw.size < 2 or not np.isfinite(raw).all():
                        raise ValueError("invalid classification scores")
                    if classes and raw.size != classes:
                        raise ValueError("inconsistent output class count")
                    classes = int(raw.size)
                    if label >= classes:
                        raise ValueError("dataset label exceeds model output classes")
                    if repeat == 0:
                        # Stable ties, lower class index first. No per-image predictions exported.
                        ranking = np.argsort(-raw.astype(np.float64), kind="stable")[:min(5, classes)]
                        hit = int(ranking[0]) == label
                        correct1 += int(hit)
                        correct5 += int(label in ranking)
                        counts = per_class.setdefault(label, [0, 0])
                        counts[0] += 1
                        counts[1] += int(hit)
                    end_to_end_ms.append((time.perf_counter_ns() - start) / 1e6)
            wall = time.perf_counter() - wall_start
            cpu_end = process.cpu_times()
    cpu_seconds = (cpu_end.user - cpu_start.user) + (cpu_end.system - cpu_start.system)
    count = len(dataset)
    logical_cpus = psutil.cpu_count(logical=True) or 1
    mib = 1024 ** 2
    return {
        "schema_version": 1,
        "scope": "offline_image_classification",
        "environment": {
            "os": platform.platform(), "architecture": platform.machine(),
            "python": platform.python_version(), "onnxruntime": ort.__version__,
            "logical_cpus": logical_cpus, "provider": "CPUExecutionProvider",
        },
        "config": {
            "width": args.width, "height": args.height, "layout": args.layout,
            "mean": args.mean, "std": args.std, "resize": "bilinear_stretch",
            "threads": args.threads, "warmup": args.warmup, "repeats": args.repeats,
            "images": count, "classes": classes,
        },
        "startup": {"model_load_ms": load_ms, "warmup_ms": warmup_ms},
        "latency": {
            "preprocess": latency(preprocess_ms),
            "inference": latency(inference_ms),
            "end_to_end": latency(end_to_end_ms),
        },
        "throughput_images_per_second": len(inference_ms) / wall,
        "cpu": {
            "process_cpu_seconds": cpu_seconds,
            "measured_wall_seconds": wall,
            "average_percent_one_core": 100 * cpu_seconds / wall,
            "average_percent_machine": 100 * cpu_seconds / wall / logical_cpus,
        },
        "memory": {
            "baseline_rss_mib": baseline_rss / mib,
            "model_loaded_rss_mib": loaded_rss / mib,
            "sampled_peak_rss_mib": all_memory.peak / mib,
            "measured_sampled_peak_rss_mib": measured_memory.peak / mib,
            "peak_delta_mib": max(0, all_memory.peak - baseline_rss) / mib,
            "sampling_interval_ms": 10,
        },
        "accuracy": {
            "evaluated_images": count, "top1_correct": correct1,
            "top1_percent": 100 * correct1 / count,
            "top5_correct": correct5, "top_k": min(5, classes),
            "top5_percent": 100 * correct5 / count,
            "macro_top1_percent": 100 * statistics.fmean(hit / total for total, hit in per_class.values()),
            "per_class": [{"class": label, "count": total, "correct": hit}
                          for label, (total, hit) in sorted(per_class.items())],
        },
    }


def parser():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--model", type=Path, required=True)
    p.add_argument("--dataset", type=Path, required=True, help="CSV with image,label")
    p.add_argument("--image-root", type=Path, required=True)
    p.add_argument("--width", type=positive, required=True)
    p.add_argument("--height", type=positive, required=True)
    p.add_argument("--layout", choices=["NCHW", "NHWC"], default="NCHW")
    p.add_argument("--mean", type=float, nargs=3, default=[0., 0., 0.])
    p.add_argument("--std", type=float, nargs=3, default=[1., 1., 1.])
    p.add_argument("--threads", type=positive, default=1)
    p.add_argument("--warmup", type=nonnegative, default=5)
    p.add_argument("--repeats", type=positive, default=3)
    p.add_argument("--output", type=Path, required=True)
    return p


def main():
    args = parser().parse_args()
    report = run(args)
    args.output.parent.mkdir(parents=True, exist_ok=True)
    # Exclusive creation avoids accidentally overwriting the dataset or model.
    with args.output.open("x", encoding="utf-8") as file:
        json.dump(report, file, indent=2, allow_nan=False)
        file.write("\n")
    print(json.dumps(report, indent=2, allow_nan=False))


if __name__ == "__main__":
    main()
