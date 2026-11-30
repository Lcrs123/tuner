# Guitar Tuner App - Capacitor Android

## Overview
This is a vanilla JavaScript guitar tuner PWA converted to an Android app using Capacitor. The app uses Web Audio API to detect pitch from the microphone.

## Architecture

### Core Components
- **main.js** - Audio processing pipeline with autocorrelation algorithm
- **main.css** - Complete styling with gradient backgrounds
- **index.html** - PWA manifest and UI structure
- **manifest.json** - PWA configuration

### Audio Processing Pipeline
1. Microstream ? AudioContext ? AnalyserNode ? Autocorrelation Algorithm
2. Pitch detection with parabolic interpolation for sub-sample precision
3. Frequency smoothing with weighted moving average (window size 8)
4. Note conversion based on A4=440Hz reference

## Build & Development

### Prerequisites
- Node.js and npm installed
- Android SDK (for building APKs)
- Android Studio (recommended for debugging)

### Setup Commands
`ash
# Install Capacitor packages
npm install @capacitor/cli @capacitor/android

# Sync web assets to Android platform
npx cap sync android

# Open in Android Studio
npx cap open android

# Build APK
npx cap build android
`

### Installation Script
The project includes install_capacitor.bat to install Capacitor dependencies.

## Android Configuration

### Permissions
- RECORD_AUDIO - Microphone access (required for pitch detection)
- INTERNET - Required for PWA features

### App Configuration
- Package ID: io.lucastuner.guitartuner
- App Name: GuitarTuner
- Web Directory: www

## Development Workflow

1. **Edit web assets** in www/ directory (index.html, main.js, main.css)
2. **Sync changes** to Android: 
px cap sync android
3. **Test on device** - Open Android Studio or build APK
4. **Build APK**: 
px cap build android

## Platform-Specific Notes

### Icon Assets
Multiple icon sizes in www/ for different platforms:
- 72px, 87px, 114px, 120px, 152px, 180px, 192px, 512px

### Audio Permissions
Android runtime permission required. The app requests microphone access when user clicks "Start Listening".

### Build Variants
- Debug: Development builds with debug symbols
- Release: Optimized production builds

## Testing

- Test on actual devices (emulators may have audio limitations)
- Verify microphone permission flow
- Test edge cases: no sound, quiet sound, loud sound
- Cross-device testing for Web Audio API compatibility

## Troubleshooting

### "No such module" errors
Run: 
pm install @capacitor/cli @capacitor/android

### Permission denied for microphone
Check AndroidManifest.xml has RECORD_AUDIO permission
Verify device grants permission at runtime

### Build failures
- Ensure Android SDK is installed
- Run 
px cap sync android to regenerate platform files
- Check capacitor.config.json for correct settings

## Resources

- [Capacitor Documentation](https://capacitorjs.com/docs)
- [Web Audio API](https://developer.mozilla.org/en-US/docs/Web/API/Web_Audio_API)
- [Autocorrelation Algorithm](https://developer.mozilla.org/en-US/docs/Web/API/Web_Audio_API/Using_AudioContext#pitch_detection)
