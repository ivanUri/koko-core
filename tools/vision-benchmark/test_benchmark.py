import csv
import tempfile
import unittest
from pathlib import Path

from benchmark import latency, load_dataset, parser, run


class MetricsTests(unittest.TestCase):
    def test_percentiles(self):
        result = latency([1.0, 2.0, 3.0])
        self.assertEqual(result["p50_ms"], 2.0)
        self.assertAlmostEqual(result["p95_ms"], 2.9)

    def test_dataset(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            (root / "a.png").touch()
            manifest = root / "data.csv"
            manifest.write_text("image,label\na.png,0\n", encoding="utf-8")
            self.assertEqual(load_dataset(manifest, root), [(root / "a.png", 0)])
            manifest.write_text("image,label\na.png,0\na.png,1\n", encoding="utf-8")
            with self.assertRaises(ValueError):
                load_dataset(manifest, root)

    def test_synthetic_classifier(self):
        import onnx
        from onnx import helper, TensorProto
        from PIL import Image

        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            # Synthetic RGB classification fixture; no external model or network.
            graph = helper.make_graph(
                [helper.make_node("ReduceMean", ["input"], ["scores"], axes=[2, 3], keepdims=0)],
                "rgb_means",
                [helper.make_tensor_value_info("input", TensorProto.FLOAT, [1, 3, 8, 8])],
                [helper.make_tensor_value_info("scores", TensorProto.FLOAT, [1, 3])],
            )
            model = helper.make_model(graph, opset_imports=[helper.make_opsetid("", 13)], ir_version=8)
            onnx.checker.check_model(model)
            onnx.save(model, root / "rgb.onnx")
            with (root / "data.csv").open("w", newline="", encoding="utf-8") as f:
                writer = csv.writer(f)
                writer.writerow(["image", "label"])
                for label, rgb in enumerate([(255, 0, 0), (0, 255, 0), (0, 0, 255)]):
                    name = f"{label}.png"
                    Image.new("RGB", (8, 8), rgb).save(root / name)
                    writer.writerow([name, label])
            args = parser().parse_args([
                "--model", str(root / "rgb.onnx"), "--dataset", str(root / "data.csv"),
                "--image-root", str(root), "--width", "8", "--height", "8",
                "--warmup", "1", "--repeats", "2", "--output", str(root / "report.json"),
            ])
            result = run(args)
            self.assertEqual(result["accuracy"]["evaluated_images"], 3)
            self.assertEqual(result["accuracy"]["top1_percent"], 100)
            self.assertEqual(result["latency"]["inference"]["count"], 6)
            self.assertGreater(result["throughput_images_per_second"], 0)
            self.assertGreaterEqual(result["memory"]["sampled_peak_rss_mib"], result["memory"]["baseline_rss_mib"])


if __name__ == "__main__":
    unittest.main()
