# Koko offline vision benchmark

Standalone CPU evaluation for ordinary ONNX image classification models and local, labeled images. It has no Koko browser dependency, browser integration, page interaction, prediction-serving endpoint or challenge automation. Reports contain aggregate metrics only.

## Setup (Python 3.10+)

From this directory on macOS/Linux:

```sh
python3 -m venv .venv
source .venv/bin/activate
python -m pip install -r requirements.txt
```

Windows PowerShell: use `py -3 -m venv .venv`, then `.\.venv\Scripts\Activate.ps1` and the same pip command.

Use a trusted local model with one RGB float32 image input, batch size 1, and one classification score tensor of shape [1, classes] or [classes]. Object detection and segmentation models are intentionally not supported. Choose image layout, dimensions and normalization to match the model's training preprocessing. RGB is bilinearly resized by stretching, scaled to [0,1], then normalized by the supplied mean and standard deviation.

The local CSV contains image paths relative to the image root and zero-based numeric ground-truth class labels:

```csv
image,label
apple.png,0
banana.png,1
orange.png,2
```

Use a representative held-out dataset, not the training set.

```sh
python benchmark.py --model /path/to/fruit-classifier.onnx --dataset /path/to/labels.csv --image-root /path/to/images --width 224 --height 224 --threads 1 --warmup 10 --repeats 3 --output reports/fruit-cpu-1.json
```

Repeat with a different output filename and thread count to compare results. The output file must not already exist. Input files remain unchanged. Model and dataset downloads are not performed by the tool.

## Metrics

- Model initialization and warmup time are measured separately.
- Preprocessing, session.run inference and end-to-end latency: mean, min, p50, p95, p99, max.
- Throughput includes sequential image decoding, inference and evaluation.
- CPU process user+system time, average percent of one logical CPU (can exceed 100%) and normalized percent of all logical CPUs.
- RSS baseline, loaded RSS and 10 ms sampled process peak; sampling may miss short peaks. This is not system RAM or GPU memory.
- Top-1, top-k (k=min(5, classes)), macro top-1 and per-class counts. Accuracy is measured once per image; repeat passes measure latency, not extra independent accuracy samples.

CPU provider only, sequential batch size 1, default count-based benchmarking; no claim of cross-device performance without measured reports. End-to-end timing excludes initialization, warmup and report writing. First pass includes accuracy calculation. Filesystem caching and host load can affect comparisons.

## Tests

```sh
python -m pip install -r requirements-dev.txt
python -m unittest -v test_benchmark
```

The integration test generates a tiny RGB classifier and three synthetic color images offline. It checks classification, repeated inference counts and resource metrics. No browser or model assets from the CAPTCHA directory are used.
