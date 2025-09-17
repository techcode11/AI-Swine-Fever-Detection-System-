# AI Pig Health Scanner Setup Guide

This guide will help you set up and use the AI Pig Health Scanner for analyzing pig health through image analysis.

## Overview

The AI Pig Health Scanner uses advanced machine learning models to analyze pig images and provide health assessments, disease detection, and recommendations. It combines:

- **ONNX Runtime** for fast inference
- **YOLOv8** for object detection
- **Custom AI analysis** for pig health assessment
- **Fallback analysis** when AI models are not available

## Quick Setup

### Option 1: Automated Setup (Recommended)

**For Windows:**
```bash
# Run the setup script
setup-scanner.bat
```

**For PowerShell:**
```powershell
# Run the PowerShell setup script
.\setup-scanner.ps1
```

### Option 2: Manual Setup

1. **Install Python 3.8 or higher**
   - Download from: https://www.python.org/downloads/
   - Make sure to check "Add Python to PATH" during installation

2. **Create virtual environment**
   ```bash
   python -m venv .venv
   ```

3. **Activate virtual environment**
   ```bash
   # Windows
   .venv\Scripts\activate
   
   # Linux/Mac
   source .venv/bin/activate
   ```

4. **Install required packages**
   ```bash
   pip install --upgrade pip
   pip install -r requirements-onnx.txt
   ```

## Verification

After setup, verify everything is working:

```bash
# Check scanner status
php artisan scanner:status

# Test ONNX script
python script/onnx_detect.py --help
```

## Usage

### Web Interface

1. **Access the Scanner**
   - Navigate to `/scanner` in your web application
   - Or click "AI Scanner" in the navigation menu

2. **Upload Images**
   - Drag and drop pig images or click to browse
   - Supports up to 10 images per scan
   - Supported formats: JPEG, PNG, WebP

3. **Configure Scan**
   - Select location (optional)
   - Choose scan type: Health Check, Disease Detection, or General Assessment
   - Add pig ID and notes (optional)
   - Choose scan mode: Quick or Detailed

4. **View Results**
   - Real-time analysis results
   - Health status and risk score
   - Detected symptoms and conditions
   - Recommendations and next actions

### Command Line Interface

```bash
# Basic usage
python script/onnx_detect.py --image path/to/image.jpg --save output.jpg

# With custom parameters
python script/onnx_detect.py \
  --image pig_photo.jpg \
  --model models/yolov8n.onnx \
  --imgsz 640 \
  --conf 0.25 \
  --save results/annotated_image.jpg
```

## Features

### AI Analysis Capabilities

- **Health Assessment**: Overall health status and risk scoring
- **Symptom Detection**: Identifies various health indicators
- **Disease Recognition**: Detects potential conditions like:
  - African Swine Fever
  - Classical Swine Fever
  - Porcine Reproductive Respiratory Syndrome
  - Swine Influenza
  - Parasitic Infections

### Scan Types

1. **Health Check**: General health assessment
2. **Disease Detection**: Focused on disease identification
3. **General Assessment**: Comprehensive evaluation

### Scan Modes

1. **Quick Scan**: Fast analysis for routine checks
2. **Detailed Analysis**: Comprehensive assessment with detailed recommendations

## API Endpoints

The scanner provides several API endpoints:

- `GET /scanner` - Scanner interface
- `POST /scanner/scan` - Perform scan analysis
- `GET /scanner/result/{id}` - Get scan results
- `GET /scanner/recent` - Get recent scans
- `GET /scanner/status` - Check scanner status
- `GET /scanner/stats` - Get scan statistics
- `POST /scanner/export` - Export scan results

## Configuration

### Environment Variables

Add these to your `.env` file if needed:

```env
# Scanner Configuration
SCANNER_TIMEOUT=180
SCANNER_MAX_IMAGES=10
SCANNER_MAX_FILE_SIZE=10240
```

### Model Configuration

The scanner automatically downloads and uses the YOLOv8n model. You can customize:

- Model path: `models/yolov8n.onnx`
- Image size: 640x640 (default)
- Confidence threshold: 0.25 (default)

## Troubleshooting

### Common Issues

1. **Python not found**
   - Ensure Python is installed and in PATH
   - Try using `py` instead of `python` on Windows

2. **Virtual environment issues**
   - Delete `.venv` folder and recreate
   - Ensure you're in the project root directory

3. **Package installation fails**
   - Update pip: `pip install --upgrade pip`
   - Try installing packages individually
   - Check Python version compatibility

4. **ONNX model not downloading**
   - Check internet connection
   - Ensure write permissions in project directory
   - Try running the script manually first

5. **Scanner not working in web interface**
   - Check Laravel logs: `storage/logs/laravel.log`
   - Verify file permissions
   - Run `php artisan scanner:status` for diagnostics

### Status Check

Use the built-in status checker:

```bash
# Basic status
php artisan scanner:status

# Detailed status
php artisan scanner:status --detailed
```

### Logs

Check these locations for troubleshooting:

- Laravel logs: `storage/logs/laravel.log`
- Web server logs
- Browser console for JavaScript errors

## Performance Optimization

### For Better Performance

1. **Use GPU acceleration** (if available):
   ```bash
   pip uninstall onnxruntime
   pip install onnxruntime-gpu
   ```

2. **Optimize image sizes**:
   - Resize large images before upload
   - Use appropriate image formats (JPEG for photos)

3. **Batch processing**:
   - Process multiple images in batches
   - Use the batch scan feature for multiple pigs

## Security Considerations

- Images are stored temporarily and cleaned up automatically
- All uploads are validated for file type and size
- User authentication is required for all scanner operations
- Results are stored securely in the database

## Support

If you encounter issues:

1. Check the troubleshooting section above
2. Run the status checker: `php artisan scanner:status`
3. Check Laravel logs for error messages
4. Ensure all dependencies are properly installed

## Advanced Usage

### Custom Models

To use custom models:

1. Place your ONNX model in the `models/` directory
2. Update the model path in the scanner configuration
3. Ensure the model is compatible with the expected input/output format

### Integration

The scanner can be integrated into other applications:

```php
use App\Services\TemporaryScannerService;

$scanner = app(TemporaryScannerService::class);
$result = $scanner->quickScan($images, $options);
```

## Updates

To update the scanner:

1. Pull the latest code changes
2. Update Python packages: `pip install -r requirements-onnx.txt --upgrade`
3. Clear Laravel cache: `php artisan cache:clear`
4. Run status check: `php artisan scanner:status`

