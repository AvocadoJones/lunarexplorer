#!/bin/bash

# Optimize NASA textures by converting to WebP
# This reduces file sizes by 70-80% while maintaining quality

set -e

echo "🎨 Texture Optimization Script"
echo "=============================="
echo ""

# Check if cwebp is installed
if ! command -v cwebp &> /dev/null; then
    echo "❌ Error: cwebp is not installed"
    echo ""
    echo "Install with:"
    echo "  macOS:  brew install webp"
    echo "  Linux:  sudo apt-get install webp"
    echo "  Windows: Download from https://developers.google.com/speed/webp/download"
    exit 1
fi

echo "✅ Found cwebp: $(which cwebp)"
echo ""

# Function to convert image to WebP
convert_to_webp() {
    local input=$1
    local quality=${2:-85}
    local output="${input%.jpg}.webp"
    
    if [ ! -f "$input" ]; then
        echo "⚠️  Skipping $input (not found)"
        return
    fi
    
    echo "🔄 Converting: $input"
    
    local size_before=$(du -h "$input" | cut -f1)
    
    cwebp -q $quality "$input" -o "$output" > /dev/null 2>&1
    
    local size_after=$(du -h "$output" | cut -f1)
    local size_before_bytes=$(stat -f%z "$input" 2>/dev/null || stat -c%s "$input")
    local size_after_bytes=$(stat -f%z "$output" 2>/dev/null || stat -c%s "$output")
    local reduction=$(( (size_before_bytes - size_after_bytes) * 100 / size_before_bytes ))
    
    echo "   Before: $size_before → After: $size_after (${reduction}% smaller)"
}

# Convert 1K textures (higher quality for small files)
echo "📦 Converting 1K textures..."
convert_to_webp "textures/1k/color.jpg" 90
convert_to_webp "textures/1k/displacement.jpg" 90
echo ""

# Convert 2K textures
echo "📦 Converting 2K textures..."
convert_to_webp "textures/2k/color.jpg" 85
convert_to_webp "textures/2k/displacement.jpg" 85
echo ""

# Convert 4K textures
echo "📦 Converting 4K textures..."
convert_to_webp "textures/4k/color.jpg" 85
convert_to_webp "textures/4k/displacement.jpg" 85
echo ""

# Convert 8K textures (slightly lower quality for huge files)
echo "📦 Converting 8K textures..."
convert_to_webp "textures/8k/color.jpg" 80
convert_to_webp "textures/8k/displacement.jpg" 80
echo ""

# Calculate total savings
if command -v stat &> /dev/null; then
    total_jpg=0
    total_webp=0
    
    for dir in textures/*/; do
        for jpg in "$dir"*.jpg; do
            if [ -f "$jpg" ]; then
                size=$(stat -f%z "$jpg" 2>/dev/null || stat -c%s "$jpg")
                total_jpg=$((total_jpg + size))
            fi
        done
        
        for webp in "$dir"*.webp; do
            if [ -f "$webp" ]; then
                size=$(stat -f%z "$webp" 2>/dev/null || stat -c%s "$webp")
                total_webp=$((total_webp + size))
            fi
        done
    done
    
    total_saved=$((total_jpg - total_webp))
    percent_saved=$(( (total_saved * 100) / total_jpg ))
    
    total_jpg_mb=$((total_jpg / 1024 / 1024))
    total_webp_mb=$((total_webp / 1024 / 1024))
    total_saved_mb=$((total_saved / 1024 / 1024))
    
    echo "✨ Optimization Complete!"
    echo "======================="
    echo "Original JPG:  ${total_jpg_mb}MB"
    echo "Optimized WebP: ${total_webp_mb}MB"
    echo "Space Saved:   ${total_saved_mb}MB (${percent_saved}%)"
fi

echo ""
echo "📋 Summary:"
find textures -type f -name "*.webp" | while read file; do
    size=$(du -h "$file" | cut -f1)
    echo "  ✓ $file ($size)"
done

echo ""
echo "🎉 All textures optimized!"
echo ""
echo "Next steps:"
echo "  1. Update index.html to use .webp extensions"
echo "  2. Test locally to ensure textures load correctly"
echo "  3. Commit and push to GitHub"
echo "  4. Deploy to Cloudflare Pages"
echo ""
echo "Optional: Delete original JPG files to save space:"
echo "  find textures -name '*.jpg' -delete"
echo ""
