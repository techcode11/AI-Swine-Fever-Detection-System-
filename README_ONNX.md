### ONNX Object Detection (YOLOv8n)

This repo includes a minimal ONNX Runtime object detection script that will auto-export a pretrained YOLOv8n model to ONNX on first run.

### 1) Setup (Windows)

```bash
python -m venv .venv
.venv\Scripts\activate
pip install -r requirements-onnx.txt
```

- GPU (optional): if you have CUDA, install `onnxruntime-gpu` and uninstall `onnxruntime`:
```bash
pip uninstall -y onnxruntime && pip install onnxruntime-gpu
```

### 2) Run inference

```bash
python script\onnx_detect.py --image path\to\image.jpg --save runs\onnx\out.jpg
```

The first run downloads `yolov8n.pt` and exports `models\yolov8n.onnx` (with in-graph NMS). Subsequent runs use the saved ONNX.

### Common flags

- `--model` path to an existing ONNX model (default `models/yolov8n.onnx`)
- `--imgsz` inference image size (square), default 640
- `--conf` confidence threshold, default 0.25
- `--no-export` disable auto-export and require an existing ONNX file

### Notes

- Classes: COCO 80 classes (e.g., person, car, dog, etc.).
- Output: saved visualization at the `--save` path, or a count summary if `--save` is omitted.
- Internet is required on first export to fetch `yolov8n.pt` from Ultralytics.
- If OpenCV GUI is not desired/available, this script only writes files and prints to stdout.
