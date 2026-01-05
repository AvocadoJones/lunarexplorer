#!/bin/bash

# Download NASA CGI Moon Kit Textures
# This script downloads textures from NASA's Scientific Visualization Studio

set -e

echo "🌑 NASA CGI Moon Kit Texture Downloader"
echo "========================================"
echo ""

# Create texture directories
echo "📁 Creating texture directories..."
mkdir -p textures/{1k,2k,4k,8k}

# Base URL
BASE_URL="https://svs.gsfc.nasa.gov/vis/a000000/a004700/a004720"

# Function to download with progress
download_with_progress() {
    local url=$1
    local output=$2
    local name=$3
    
    echo "⬇️  Downloading $name..."
    
    if command -v wget &> /dev/null; then
        wget --progress=bar:force "$url" -O "$output" 2>&1 | \
            grep --line-buffered "%" | \
            sed -u -e "s,\.,,g" | \
            awk '{printf("\r%4s\n", $2)}'
    elif command -v curl &> /dev/null; then
        curl -# -L "$url" -o "$output"
    else
        echo "❌ Error: Neither wget nor curl is installed"
        exit 1
    fi
    
    echo "✅ Downloaded $name"
}

# Download 1K textures
echo ""
echo "📥 Downloading 1K textures (~500KB)..."
download_with_progress \
    "$BASE_URL/lroc_color_poles_1k.jpg" \
    "textures/1k/color.jpg" \
    "1K Color Map"

download_with_progress \
    "$BASE_URL/ldem_3_8bit.jpg" \
    "textures/1k/displacement.jpg" \
    "1K Displacement Map"

# Download 2K textures
echo ""
echo "📥 Downloading 2K textures (~1.5MB)..."
download_with_progress \
    "$BASE_URL/lroc_color_poles_2k.jpg" \
    "textures/2k/color.jpg" \
    "2K Color Map"

cp textures/1k/displacement.jpg textures/2k/displacement.jpg
echo "✅ Copied displacement map for 2K"

# Download 4K textures
echo ""
echo "📥 Downloading 4K textures (~12MB)..."
download_with_progress \
    "$BASE_URL/lroc_color_poles_4k.jpg" \
    "textures/4k/color.jpg" \
    "4K Color Map"

download_with_progress \
    "$BASE_URL/ldem_16_uint.jpg" \
    "textures/4k/displacement.jpg" \
    "4K Displacement Map"

# Download 8K textures
echo ""
echo "📥 Downloading 8K textures (~48MB) - this may take a while..."
download_with_progress \
    "$BASE_URL/lroc_color_poles_8k.jpg" \
    "textures/8k/color.jpg" \
    "8K Color Map"

cp textures/4k/displacement.jpg textures/8k/displacement.jpg
echo "✅ Copied displacement map for 8K"

# Summary
echo ""
echo "✨ Download Complete!"
echo "===================="
echo "Downloaded textures:"
echo "  • 1K: $(du -h textures/1k/color.jpg | cut -f1)"
echo "  • 2K: $(du -h textures/2k/color.jpg | cut -f1)"
echo "  • 4K: $(du -h textures/4k/color.jpg | cut -f1)"
echo "  • 8K: $(du -h textures/8k/color.jpg | cut -f1)"
echo ""
echo "Total size: $(du -sh textures | cut -f1)"
echo ""
echo "Next steps:"
echo "  1. Run ./scripts/optimize-textures.sh to convert to WebP"
echo "  2. Commit and push to GitHub"
echo "  3. Deploy to Cloudflare Pages"
echo ""
