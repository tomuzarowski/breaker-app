# Breaker

A native macOS Pomodoro timer app built with SwiftUI.

## Features

- **Preset Timers**: Quick access to 20, 40, and 60-minute sessions
- **Custom Duration**: Set your own timer from 1 minute to 2 hours
- **Visual Progress**: 200x200 progress circle with a growing center dot
- **Transport Controls**: Start, pause, resume, and reset functionality
- **Audio Alert**: Plays a sound when the timer completes
- **Clean UI**: Minimalist design with smooth animations

## Requirements

- macOS 14.0+
- Xcode 16.0+
- Swift 5.0

## Installation

1. Clone the repository:
   ```bash
   git clone https://github.com/yourusername/breaker.git
   cd breaker
   ```

2. Open the project in Xcode:
   ```bash
   open Breaker/Breaker.xcodeproj
   ```

3. Build and run the app (⌘+R)

4. For Alfred/Raycast/Launcher discovery, install the built app into `~/Applications`:
   ```bash
   mkdir -p ~/Applications
   APP_PATH="$(find ~/Library/Developer/Xcode/DerivedData -path '*/Build/Products/Debug/Breaker.app' -print -quit)"
   cp -R "$APP_PATH" ~/Applications/
   /System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Support/lsregister -f ~/Applications/Breaker.app
   mdimport ~/Applications/Breaker.app
   ```

## Project Structure

```
Breaker/
├── Breaker/
│   ├── BreakerApp.swift           # App entry point
│   ├── Models/
│   │   ├── TimerConfig.swift      # Timer configuration
│   │   └── TimerStatus.swift      # Timer state enum
│   ├── ViewModels/
│   │   └── TimerViewModel.swift   # Timer logic and state management
│   ├── Views/
│   │   ├── TimerScreen.swift      # Main timer interface
│   │   ├── ProgressCircleView.swift
│   │   ├── PresetButton.swift
│   │   ├── CustomTimePicker.swift
│   │   ├── TransportControls.swift
│   │   └── ParticleView.swift
│   ├── Services/
│   │   └── TimerEngine.swift      # Core timing functionality
│   └── DesignSystem/
│       └── DesignTokens.swift     # Design constants
└── BreakerTests/
    ├── TimerViewModelTests.swift
    └── TimeFormattingTests.swift
```

## Usage

1. Launch the app
2. Select a preset (20/40/60 minutes) or use custom time
3. Click the play button to start
4. Pause or reset as needed
5. The timer will alert you when time is up

## Architecture

The app follows MVVM architecture:

- **TimerViewModel**: Manages timer state, countdown logic, and UI bindings
- **TimerEngine**: Handles precise timing to avoid drift
- **Views**: SwiftUI components for the user interface

## Development

### Building

The project uses [XcodeGen](https://github.com/yonaskolb/XcodeGen). To regenerate the project:

```bash
cd Breaker
xcodegen generate
```

### Testing

Run unit tests with ⌘+U in Xcode or:

```bash
xcodebuild test -project Breaker.xcodeproj -scheme Breaker -destination 'platform=macOS'
```

## License

MIT License - feel free to use and modify as needed.

## Roadmap

- [ ] Add menu bar support
- [ ] Implement persistent timer state
- [ ] Add notifications for timer completion
- [ ] Statistics and history tracking
- [ ] Keyboard shortcuts

---

Built with SwiftUI for macOS.
