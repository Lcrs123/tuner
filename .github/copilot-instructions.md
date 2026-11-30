# Guitar Tuner - Capacitor Android App

## Project Overview

This is a vanilla JavaScript guitar tuner PWA converted to an Android app using Capacitor. The app uses Web Audio API to detect pitch from the microphone.

## Architecture

### Core Files
- **www/main.js** - Audio processing with autocorrelation algorithm
- **www/main.css** - Complete styling
- **www/index.html** - PWA manifest and UI
- **www/manifest.json** - PWA configuration
- **capacitor.config.json** - Capacitor configuration

### Audio Pipeline
1. Microstream -> AudioContext -> AnalyserNode -> Autocorrelation
2. Parabolic interpolation for sub-sample frequency precision
3. Weighted moving average smoothing (window size 8)
4. Logarithmic frequency-to-note mapping (A4=440Hz reference)

## Build & Development

### Prerequisites
- Node.js and npm
- Android SDK (for APK builds)
- Android Studio (recommended)

### Setup
`bash
# Install Capacitor
npm install @capacitor/cli @capacitor/android

# Sync web to Android platform
npx cap sync android

# Open in Android Studio
npx cap open android

# Build APK
npx cap build android
`

## Configuration

### capacitor.config.json
`json
{
  "appId": "io.lucastuner.guitartuner",
  "appName": "GuitarTuner",
  "webDir": "www"
}
`

### AndroidManifest.xml
- RECORD_AUDIO permission for microphone access
- INTERNET permission for PWA features

## Development Workflow

1. **Edit web assets** in www/ directory
2. **Sync changes** to Android: 
npx cap sync android
3. **Test** on device or emulator
4. **Build APK**: 
npx cap build android

## Platform-Specific Notes

### Icons
Multiple sizes in www/ for different platforms (72px, 87px, 114px, 120px, 152px, 180px, 192px, 512px)

### Audio Permissions
Android runtime permission required. Requested when user clicks "Start Listening".

### Build Variants
- Debug: Development builds
- Release: Optimized production builds

## Testing

- Test on actual devices (emulators may have audio limitations)
- Verify microphone permission flow
- Test edge cases: no sound, quiet/loud sound

## Troubleshooting

### Common Issues
- "No such module": Run 
npx cap install @capacitor/cli @capacitor/android
- Permission denied: Check AndroidManifest.xml has RECORD_AUDIO
- Build failures: Run 
npx cap sync android to regenerate platform files

## Resources

- [Capacitor Docs](https://capacitorjs.com/docs)
- [Web Audio API](https://developer.mozilla.org/en-US/docs/Web/API/Web_Audio_API)
- [Autocorrelation](https://developer.mozilla.org/en-US/docs/Web/API/Web_Audio_API/Using_AudioContext#pitch_detection)
