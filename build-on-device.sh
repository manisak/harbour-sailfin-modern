#!/bin/bash
# Build Sailfin Modern directly on Jolla C2
# This script should be run on the device

set -e

echo "=== Sailfin Modern Build Script ==="

# Check if running as defaultuser
if [ "$USER" != "defaultuser" ]; then
    echo "Please run as defaultuser"
    exit 1
fi

# Install build dependencies
echo "Installing build dependencies..."
echo "120812" | devel-su /bin/sh -c "pkcon install -y cmake make gcc-c++ qt5-qtcore-devel qt5-qtdeclarative-devel qt5-qtquick-devel qt5-qtmultimedia-devel qt5-qtwebsockets-devel qt5-qtconcurrent-devel mlite5-devel sailfishapp-devel git" || {
    echo "Failed to install dependencies"
    exit 1
}

# Create build directory
BUILD_DIR="$HOME/build-sailfin-modern"
mkdir -p "$BUILD_DIR"
cd "$BUILD_DIR"

# Clone repository if not exists
if [ ! -d "harbour-sailfin-modern" ]; then
    echo "Cloning repository..."
    git clone https://github.com/manisak/harbour-sailfin-modern.git
fi

cd harbour-sailfin-modern

# Initialize submodules
echo "Initializing submodules..."
git submodule update --init --recursive

# Build
echo "Building..."
mkdir -p build
cd build

cmake .. \
    -DCMAKE_BUILD_TYPE=Release \
    -DPLATFORM_SAILFISHOS=1 \
    -DSAILFIN_VERSION="0.7.0-1"

make -j$(nproc)

# Package
echo "Creating package..."
cd ..

# Create RPM structure
RPM_ROOT="$BUILD_DIR/rpm-root"
mkdir -p "$RPM_ROOT/usr/bin"
mkdir -p "$RPM_ROOT/usr/share/harbour-sailfin-modern"
mkdir -p "$RPM_ROOT/usr/share/applications"
mkdir -p "$RPM_ROOT/usr/share/icons/hicolor/86x86/apps"
mkdir -p "$RPM_ROOT/usr/share/icons/hicolor/108x108/apps"
mkdir -p "$RPM_ROOT/usr/share/icons/hicolor/128x128/apps"
mkdir -p "$RPM_ROOT/usr/share/icons/hicolor/172x172/apps"

# Copy files
cp build/sailfish/harbour-sailfin-modern "$RPM_ROOT/usr/bin/"
cp -r sailfish/qml "$RPM_ROOT/usr/share/harbour-sailfin-modern/"
cp sailfish/harbour-sailfin-modern.desktop "$RPM_ROOT/usr/share/applications/"
cp sailfish/icons/*/harbour-sailfin-modern.png "$RPM_ROOT/usr/share/icons/hicolor/"*/apps/ 2>/dev/null || true

# Create tarball for rpmbuild
cd "$BUILD_DIR"
tar czf harbour-sailfin-modern-0.7.0.tar.gz -C "$RPM_ROOT" .

echo "Build complete!"
echo "To install, run:"
echo "  echo 120812 | devel-su rpm -Uvh $BUILD_DIR/harbour-sailfin-modern-0.7.0.tar.gz"
