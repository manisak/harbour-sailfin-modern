# Sailfin Modern

A modern fork of [Sailfin](https://github.com/HenkKalkwater/harbour-sailfin), the Jellyfin client for Sailfish OS.

## Features

### New in this fork:
- **Always-on screen during playback** - Screen won't turn off while playing audio or video
- **Modern card-based UI** - Beautiful rounded corners and improved visual hierarchy
- **Enhanced section headers** - Accent lines and better typography
- **Improved spacing** - More breathing room between elements
- **Edge fade effects** - Smooth visual transitions in horizontal lists
- **Better progress indicators** - Rounded progress bars with background

### Original features:
- Browse your Jellyfin media library
- Play movies, TV shows, music and more
- Resume watching where you left off
- Remote control other Jellyfin clients
- Multiple server support
- Beautiful Silica UI

## Screenshots

_Coming soon_

## Building

### Requirements
- Sailfish OS SDK
- CMake 3.10+
- Qt 5.6+

### Build instructions

```bash
# Clone the repository
git clone https://github.com/manisak/harbour-sailfin-modern.git
cd harbour-sailfin-modern

# Initialize submodules
git submodule update --init --recursive

# Build using Sailfish SDK
mb2 -t SailfishOS-latest-aarch64 build
```

## Installation

Download the latest RPM from the [releases page](https://github.com/manisak/harbour-sailfin-modern/releases) and install:

```bash
devel-su pkcon install-local harbour-sailfin-modern-*.rpm
```

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## License

This project is licensed under the LGPL-2.1-or-later License - see the [LICENSE](LICENSE) file for details.

## Acknowledgments

- Original Sailfin by [Chris Josten](https://github.com/HenkKalkwater)
- Jellyfin team for the amazing media server
- Sailfish OS community

## Links

- [Original Sailfin](https://github.com/HenkKalkwater/harbour-sailfin)
- [Jellyfin](https://jellyfin.org)
- [Sailfish OS](https://sailfishos.org)
