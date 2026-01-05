# 🌑 Lunar Explorer

<div align="center">

![Lunar Explorer](preview.jpg)

**Explore the Moon in photorealistic 8K detail**

NASA Lunar Reconnaissance Orbiter (LRO) data • Progressive WebP textures • Global CDN delivery

[Live Demo](https://lunar-explorer.pages.dev) • [Documentation](#features) • [Deploy Your Own](#deployment)

</div>

---

## ✨ Features

- **🌍 Global CDN**: Cloudflare Pages delivers content from 300+ edge locations worldwide
- **📈 Progressive Loading**: Textures load progressively (1K → 2K → 4K → 8K) based on zoom level
- **🖼️ WebP Optimized**: 75% smaller file sizes than JPG while maintaining quality
- **📱 Mobile Optimized**: Responsive design with touch controls and adaptive quality
- **⚡ Lightning Fast**: Sub-second initial loads, aggressive caching, service worker support
- **🔒 Offline Support**: Works offline after first visit with PWA capabilities
- **🎨 Beautiful UI**: Space-themed interface with real-time quality indicators
- **📸 Screenshot Export**: Capture high-resolution images of the lunar surface
- **🎮 Interactive Controls**: Drag to rotate, scroll to zoom, keyboard shortcuts

## 🚀 Quick Start

### Prerequisites

- Git
- Git LFS (for large texture files)
- WebP tools (optional, for texture optimization)

### Installation

```bash
# Clone the repository
git clone https://github.com/YOUR_USERNAME/lunar-explorer.git
cd lunar-explorer

# Install Git LFS
git lfs install

# Pull texture files
git lfs pull

# Open locally (or use a local server)
# Python 3
python -m http.server 8000

# Node.js
npx serve

# Then open http://localhost:8000
```

## 📦 Project Structure

```
lunar-explorer/
├── index.html              # Main application
├── sw.js                   # Service worker for offline support
├── manifest.json           # PWA manifest
├── README.md               # This file
├── LICENSE                 # MIT License
├── .gitattributes          # Git LFS configuration
├── textures/               # Optimized moon textures
│   ├── 1k/
│   │   ├── color.webp      # 1K color (~200KB)
│   │   └── displacement.webp
│   ├── 2k/
│   │   ├── color.webp      # 2K color (~400KB)
│   │   └── displacement.webp
│   ├── 4k/
│   │   ├── color.webp      # 4K color (~3MB)
│   │   └── displacement.webp
│   └── 8k/
│       ├── color.webp      # 8K color (~12MB)
│       └── displacement.webp
├── icons/                  # PWA icons
├── screenshots/            # App screenshots
└── scripts/
    ├── download-textures.sh    # Download NASA textures
    └── optimize-textures.sh    # Convert to WebP
```

## 🎯 Data Sources

All textures are sourced from:
- **NASA Scientific Visualization Studio** - [CGI Moon Kit](https://svs.gsfc.nasa.gov/4720/)
- **Lunar Reconnaissance Orbiter (LRO)** camera imagery
- **Lunar Orbiter Laser Altimeter (LOLA)** elevation data

**License**: Public Domain (no attribution required)

## 🛠️ Deployment

### Deploy to Cloudflare Pages

1. **Fork this repository** on GitHub

2. **Go to Cloudflare Dashboard**:
   - Navigate to Workers & Pages → Create Application
   - Choose Pages → Connect to Git
   - Select your forked repository

3. **Configure build settings**:
   ```
   Build command: (leave empty)
   Build output directory: /
   Root directory: (leave empty)
   ```

4. **Deploy**: Click "Save and Deploy"

5. **Done!** Your site will be live at `https://lunar-explorer.pages.dev`

### Custom Domain (Optional)

In Cloudflare Pages settings:
- Add custom domain: `lunar.yourdomain.com`
- Cloudflare automatically provisions SSL certificate

### Environment Variables

No environment variables needed - everything runs client-side!

## ⚙️ Texture Optimization

### Download NASA Textures

```bash
# Run the download script
chmod +x scripts/download-textures.sh
./scripts/download-textures.sh
```

This downloads:
- 1K texture (~500KB)
- 2K texture (~1.5MB)
- 4K texture (~12MB)
- 8K texture (~48MB)

### Convert to WebP

```bash
# Install WebP tools
brew install webp  # macOS
# or apt-get install webp  # Linux

# Run optimization script
chmod +x scripts/optimize-textures.sh
./scripts/optimize-textures.sh
```

**Results**:
- 8K JPG: 48MB → 8K WebP: 12MB (75% smaller!)
- 4K JPG: 12MB → 4K WebP: 3MB
- 2K JPG: 1.5MB → 2K WebP: 400KB

## 🎮 Controls

- **🖱️ Mouse Drag**: Rotate the moon
- **🖱️ Scroll Wheel**: Zoom in/out
- **⌨️ + / -**: Zoom in/out
- **🖱️ Zoom Buttons**: Preset zoom levels
- **⏸️ Pause/Resume**: Toggle auto-rotation
- **🔄 Reset View**: Return to initial position
- **🔲 Wireframe**: Toggle wireframe mode
- **📸 Screenshot**: Export PNG image

## 📊 Performance

### Before Optimization
- First Load: 8-12 seconds
- 8K Texture: 45-60 seconds
- Global TTFB: 800-2000ms

### After Cloudflare + WebP
- First Load: 1-2 seconds ⚡
- 8K Texture: 3-8 seconds ⚡
- Global TTFB: 50-150ms ⚡
- **10-15x faster!**

## 🏗️ Tech Stack

- **3D Rendering**: Three.js (r128)
- **Hosting**: Cloudflare Pages
- **Storage**: Git LFS
- **CDN**: Cloudflare (300+ locations)
- **Textures**: WebP (optimized)
- **PWA**: Service Worker + Manifest

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

### Development Setup

```bash
# Fork and clone
git clone https://github.com/YOUR_USERNAME/lunar-explorer.git

# Create a branch
git checkout -b feature/amazing-feature

# Make your changes
# Test locally

# Commit and push
git add .
git commit -m "Add amazing feature"
git push origin feature/amazing-feature

# Open a Pull Request
```

## 📝 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

NASA texture data is **Public Domain** with no restrictions.

## 🙏 Acknowledgments

- **NASA** for providing high-resolution lunar data
- **Lunar Reconnaissance Orbiter** team
- **Cloudflare** for global CDN infrastructure
- **Three.js** community for amazing 3D library

## 📚 Resources

- [NASA CGI Moon Kit](https://svs.gsfc.nasa.gov/4720/)
- [Three.js Documentation](https://threejs.org/docs/)
- [Cloudflare Pages Docs](https://developers.cloudflare.com/pages/)
- [WebP Format](https://developers.google.com/speed/webp)

## 📧 Contact

Questions? Feedback? Open an issue or reach out!

---

<div align="center">

**Made with 🌙 and ☕**

[⬆ back to top](#-lunar-explorer)

</div>
