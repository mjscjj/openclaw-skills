#!/bin/bash
# macOS Screenshot Script
# Usage: ./capture.sh [output_path]

OUTPUT_PATH="${1:-/tmp/screenshot_$(date +%Y%m%d_%H%M%S).png}"

# Try different methods
if command -v screencapture &> /dev/null; then
    screencapture -x "$OUTPUT_PATH"
    echo "Screenshot saved to: $OUTPUT_PATH"
    exit 0
fi

# Fallback: Use Python with Quartz
python3 << 'PYTHON'
import Quartz
import CoreGraphics
import os

# Get main display
display_id = Quartz.CGMainDisplayID()

# Get display bounds
bounds = Quartz.CGDisplayBounds(display_id)
width = int(bounds.size.width)
height = int(bounds.size.height)

# Capture screen
image = Quartz.CGWindowListCreateImage(
    bounds,
    Quartz.kCGWindowListOptionOnScreenOnly,
    Quartz.kCGNullWindowID,
    Quartz.kCGWindowImageDefault
)

if image:
    # Save as PNG
    output_path = os.environ.get('OUTPUT_PATH', '/tmp/screenshot.png')
    Quartz.CGImageDestinationAddImage(
        Quartz.CGImageDestinationCreateWithURL(
            CoreGraphics.CFURLCreateFromFileSystemRepresentation(None, output_path.encode(), len(output_path), False),
            Quartz.kUTTypePNG,
            1,
            None
        ),
        image,
        None
    )
    print(f"Screenshot saved to: {output_path}")
else:
    print("Screenshot failed")
    exit(1)
PYTHON
