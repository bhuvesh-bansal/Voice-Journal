# 🎙️ Voice Journal - Moment

A beautiful, voice-first journaling app for iOS that transforms your thoughts into organized journal entries through natural speech.

![iOS](https://img.shields.io/badge/iOS-17.0+-blue.svg)
![Swift](https://img.shields.io/badge/Swift-5.9-orange.svg)
![SwiftUI](https://img.shields.io/badge/SwiftUI-5.0-green.svg)
![SwiftData](https://img.shields.io/badge/SwiftData-1.0-purple.svg)

## ✨ Features

### 🎤 Voice-First Experience
- **Natural Voice Recording**: Tap to start, hold to stop - intuitive recording controls
- **Real-time Audio Visualization**: Beautiful animated waveforms that respond to your voice
- **Smart Transcription**: Automatic speech-to-text conversion using Apple's Speech framework
- **Audio Playback**: Listen to your original recordings with speed control (0.5x - 2.0x)

### 📝 Intelligent Journaling
- **Auto-Generated Titles**: Smart title generation from your spoken content
- **Rich Text Entries**: Full transcription with timestamps and duration
- **Search & Discovery**: Find entries by content, title, or date
- **Timeline View**: Beautiful chronological display of your journal entries

### 🎨 Personalization
- **Multiple Themes**: Choose from 6 beautiful color schemes (Default, Ocean, Sunset, Forest, Cosmic, Minimal)
- **Dynamic UI**: Theme-aware interface that adapts to your preferences
- **Customizable Experience**: Personalize your journaling environment

### 📊 Analytics & Insights
- **Journaling Streaks**: Track your consistency and build habits
- **Entry Statistics**: View total entries, words, and recording time
- **Activity Charts**: Visualize your journaling patterns over time
- **Personal Insights**: Discover trends in your thoughts and entries

### 🔧 Advanced Features
- **Export Options**: Share entries as text files or audio recordings
- **Background Recording**: Continue recording even when the app is backgrounded
- **Live Activities**: See recording status in Dynamic Island
- **Haptic Feedback**: Rich tactile responses for better user experience
- **Siri Shortcuts**: Quick access to start recording (placeholder for future implementation)

### 🛡️ Privacy & Security
- **Local Storage**: All data stored securely on your device using SwiftData
- **No Cloud Sync**: Your thoughts remain private and personal
- **Permission-Based**: Clear explanations for microphone and speech recognition access

## 🏗️ Technical Architecture

### Built With Modern iOS Technologies
- **SwiftUI**: Declarative UI framework for beautiful, responsive interfaces
- **SwiftData**: Modern data persistence with type-safe queries
- **AVFoundation**: Professional audio recording and playback
- **Speech Framework**: On-device speech recognition
- **Live Activities**: Real-time recording status in Dynamic Island
- **@Observable**: Modern state management with Swift's observation system

### Project Structure
```
Voice Journal/
├── Models/                 # Data models and managers
│   ├── JournalEntry.swift
│   ├── AppState.swift
│   ├── ThemeManager.swift
│   └── AnalyticsManager.swift
├── Views/                  # SwiftUI views
│   ├── Recording/         # Voice capture interface
│   ├── Journal/           # Timeline and entry views
│   ├── Analytics/         # Statistics and insights
│   ├── Settings/          # Preferences and configuration
│   └── Components/        # Reusable UI components
├── Utils/                  # Utility classes
│   ├── AudioRecorder.swift
│   ├── AudioPlayer.swift
│   ├── TranscriptionService.swift
│   └── ExportManager.swift
└── LiveActivities/        # Dynamic Island integration
```

## 🚀 Getting Started

### Prerequisites
- iOS 17.0 or later
- Xcode 15.0 or later
- Swift 5.9 or later

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/bhuvesh-bansal/Voice-Journal.git
   cd Voice-Journal
   ```

2. **Open in Xcode**
   ```bash
   open "Voice Journal.xcodeproj"
   ```

3. **Build and Run**
   - Select your target device or simulator
   - Press `Cmd + R` to build and run

### First Launch
1. Grant microphone permissions when prompted
2. Allow speech recognition access
3. Start recording your first journal entry!

## 📱 Usage

### Recording Your First Entry
1. **Tap the microphone button** to start recording
2. **Speak naturally** - the app will transcribe your words
3. **Hold the button for 0.8 seconds** to stop recording
4. **View your entry** in the Journal tab

### Managing Entries
- **Search**: Use the search bar to find specific entries
- **Swipe to Delete**: Remove entries you no longer need
- **Tap to View**: Open detailed view with audio playback
- **Share**: Export individual entries or your entire journal

### Customizing Your Experience
- **Change Themes**: Go to Settings → Appearance → Theme
- **Export Data**: Access Settings → Data → Export Data
- **View Analytics**: Check the Analytics tab for insights

## 🎯 Key Features in Detail

### Voice Recording
- **Intuitive Controls**: Simple tap-to-start, hold-to-stop interface
- **Audio Visualization**: Real-time waveform animation
- **Pause/Resume**: Full control over your recording session
- **Background Support**: Continue recording when switching apps

### Smart Processing
- **Automatic Transcription**: Convert speech to text seamlessly
- **Title Generation**: AI-powered title creation from content
- **Audio Preservation**: Keep original recordings for playback

### Beautiful Interface
- **Theme System**: 6 carefully crafted color schemes
- **Smooth Animations**: Delightful micro-interactions
- **Responsive Design**: Optimized for all iPhone sizes
- **Accessibility**: Full VoiceOver support

## 🔧 Development

### Building the Project
```bash
# Clean build folder
xcodebuild clean -project "Voice Journal.xcodeproj" -scheme "Voice Journal"

# Build for simulator
xcodebuild -project "Voice Journal.xcodeproj" -scheme "Voice Journal" -destination "platform=iOS Simulator,name=iPhone 15" build

# Build for device
xcodebuild -project "Voice Journal.xcodeproj" -scheme "Voice Journal" -destination "generic/platform=iOS" build
```

### Code Style
- Follow Swift API Design Guidelines
- Use SwiftUI best practices
- Implement proper error handling
- Write self-documenting code

## 🤝 Contributing

We welcome contributions! Please follow these steps:

1. **Fork the repository**
2. **Create a feature branch** (`git checkout -b feature/amazing-feature`)
3. **Commit your changes** (`git commit -m 'Add amazing feature'`)
4. **Push to the branch** (`git push origin feature/amazing-feature`)
5. **Open a Pull Request**

### Contribution Guidelines
- Follow the existing code style
- Add tests for new features
- Update documentation as needed
- Ensure all builds pass

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- **Apple**: For providing excellent frameworks (SwiftUI, SwiftData, AVFoundation, Speech)
- **iOS Community**: For inspiration and best practices
- **Beta Testers**: For valuable feedback and suggestions

## 📞 Support

If you encounter any issues or have questions:

1. **Check the Issues**: Look through existing GitHub issues
2. **Create a New Issue**: Provide detailed information about the problem
3. **Contact**: Reach out through GitHub discussions

## 🗺️ Roadmap

### Upcoming Features
- [ ] **Siri Shortcuts**: Full integration with Siri for hands-free recording
- [ ] **Apple Watch App**: Record entries directly from your wrist
- [ ] **Home Screen Widgets**: Quick access to recent entries
- [ ] **Advanced Search**: Smart filtering and tagging system
- [ ] **Cloud Sync**: Optional iCloud synchronization
- [ ] **Voice Commands**: Navigate the app using voice
- [ ] **Mood Tracking**: Analyze emotional patterns in entries
- [ ] **Export Formats**: PDF, Word, and other export options

### Version History
- **v1.0.0** - Initial release with core voice journaling features
- **v1.1.0** - Added themes and analytics (planned)
- **v1.2.0** - Siri Shortcuts integration (planned)

---

**Made with ❤️ for the iOS community**

*Transform your thoughts into organized memories with the power of voice.*