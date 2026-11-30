# Guitar Tuner - Copilot Instructions

## Project Overview

This is a vanilla JavaScript guitar tuner PWA that uses the Web Audio API to detect pitch from the microphone. The application runs entirely in the browser with no build step.

## Architecture

### Core Components

**main.js** - Single-file application containing:
- **Audio Processing Pipeline**: Microstream → AudioContext → AnalyserNode → Autocorrelation Algorithm
- **Pitch Detection**: Autocorrelation algorithm with parabolic interpolation for sub-sample precision
- **Frequency Smoothing**: Moving average with weighted samples (window size 8)
- **Note Conversion**: Logarithmic frequency-to-note mapping based on A4=440Hz reference
- **UI Updates**: `requestAnimationFrame` loop for smooth real-time display

**main.css** - Complete styling with gradient backgrounds and responsive layout

**manifest.json** - PWA configuration for installation on mobile devices

## Key Implementation Details

### Autocorrelation Algorithm
Located in `main.js`, lines ~77-119:
1. Calculates RMS to filter weak signals (< 0.01 threshold)
2. Finds amplitude zero-crossings to define correlation range
3. Computes autocorrelation across the buffer
4. Uses parabolic interpolation for sub-sample frequency precision
5. Returns `sampleRate / T0` where T0 is the peak position

### Frequency-to-Note Conversion
Lines ~54-66:
```javascript
// Reference: C0 = A4 * 2^(-4.75) where A4 = 440Hz
const C0 = 440 * Math.pow(2, -4.75);
const h = Math.round(12 * Math.log2(frequency / C0));
const octave = Math.floor(h / 12);
const n = h % 12;
```

### Pitch Smoothing
Lines ~26-42:
- Weighted moving average where recent samples have higher weight
- Weight formula: `weight = (i + 1) / frequencyHistory.length`
- Window size controlled by `SMOOTHING_WINDOW = 8`

### Cents Calculation
Lines ~153-154:
```javascript
const cents = Math.round(1200 * Math.log2(smoothedPitch / lastKnownNote.expectedFreq));
```

## Development Workflow

### Running the Application
No build step required. Open `index.html` directly in a modern browser:
- Chrome, Firefox, or Edge (latest versions)
- Requires microphone access permission
- Best tested on desktop due to microphone handling differences

### Testing Guidelines
- Test with actual stringed instruments (guitar, bass, violin)
- Test with vocal notes
- Test edge cases: no sound, very quiet sound, very loud sound
- Test on different browsers for AudioContext compatibility
- Test PWA installation on mobile devices

### Browser Compatibility
- Requires Web Audio API support
- Requires MediaDevices API for microphone access
- PWA features require HTTPS or localhost for installation prompts

## Code Conventions

### Variable Naming
- `isListening` - boolean state for active microphone access
- `lastKnownFrequency` / `lastKnownNote` - cached values for display stability
- `frequencyHistory` - array of recent frequency samples for smoothing

### Algorithm Constants
- `SMOOTHING_WINDOW = 8` - number of samples for moving average
- `HOLD_DURATION = 2000` - milliseconds to hold last detected pitch
- `fftSize = 2048` - FFT buffer size for audio analysis

### UI States
- **In Tune**: |cents| < 5 (displayed in teal with "In Tune!" message)
- **Sharp**: cents > 5 (displayed in red with positive cents value)
- **Flat**: cents < -5 (displayed in amber with negative cents value)

## Extending the Application

### Adding Guitar String Detection
The current implementation shows any detected pitch. To add specific string detection:
1. Define standard tuning frequencies: E2=82.41, A2=110, E3=164.81, B3=246.94, E4=329.63, B4=493.88
2. Map detected frequency to nearest string
3. Display string name alongside note

### Improving Pitch Accuracy
- Increase `fftSize` for better frequency resolution (tradeoff: more CPU)
- Adjust `SMOOTHING_WINDOW` for more/less smoothing
- Tune autocorrelation thresholds based on use case

### Adding Chromatic Display
- Extend note display to show which notes are active
- Use frequency histogram to show all detected pitches
- Visual feedback for multiple-string tuning

### Supporting Other Instruments
- Piano: use audio input with different frequency range
- Bass guitar: detect lower frequency range (E1=41.20 Hz minimum)
- Violin: detect higher frequency range (up to E7=2637 Hz)
