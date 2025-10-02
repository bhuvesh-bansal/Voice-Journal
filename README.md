# Moment - Voice Journal App

A voice-first journaling app that makes capturing thoughts as natural as thinking out loud. Built with SwiftUI, SwiftData, and modern iOS features.

## ✨ Features

### 🎤 Voice-First Interface
- **Creative Animated Interface**: Original design with audio-reactive circles and dynamic waves
- **Tap to Record**: Simple tap-to-start recording with intuitive controls
- **Real-time Audio Visualization**: Dynamic waves that respond to voice input in real-time
- **Pause & Resume**: Full control over recording with pause/resume functionality
- **Hold to Stop**: Long-press gesture (0.8s) to stop recording
- **Audio-Reactive Animations**: Background circles and button scale with live audio levels
- **Clear Visual States**: Idle, listening, paused, processing, and complete states

### 🧠 Smart Processing
- **Automatic Transcription**: Speech-to-text conversion using Apple's Speech framework
- **Intelligent Title Generation**: Multi-strategy approach for meaningful titles:
  - Emotional content detection (personal pronouns, feelings)
  - Meaningful phrase extraction (work, ideas, thoughts)
  - Smart first words with proper boundaries
- **Audio Data Storage**: Saves both transcribed text and original audio files
- **Error Handling**: Comprehensive error states with user-friendly messages

### 📖 Journal Timeline
- **Beautiful Timeline**: Scrollable list with custom-designed entry cards
- **Rich Entry Cards**: Title, preview, timestamp, and duration display
- **Tap to Expand**: Full entry view with complete content and metadata
- **Native Swipe Actions**: iOS-style swipe-to-delete functionality
- **Empty State**: Encouraging first entry experience with call-to-action
- **Loading States**: Smooth loading modal when opening entries
- **Success Celebrations**: Alert confirmations for completed actions

### 📱 Modern iOS Experience
- **SwiftData Integration**: Local storage with automatic persistence
- **@Observable State Management**: Reactive UI updates throughout the app
- **Live Activities**: Dynamic Island integration showing recording status
- **Dynamic Island Support**: Compact, minimal, and expanded views
- **Lock Screen Integration**: Live Activity widgets for recording status
- **Real-time Updates**: Duration, audio level, and pause state synchronization

### 🚀 Onboarding & Setup
- **Welcoming Onboarding**: 4-step introduction with beautiful animations
- **Permission Handling**: Graceful microphone and speech recognition requests
- **Splash Screen**: Polished app launch with loading animation
- **Smooth Transitions**: Animated flow between onboarding steps

### 🎨 Premium Design
- **Thoughtful Animations**: Smooth transitions and audio-reactive effects
- **Professional UI**: Ultra-thin materials, shadows, and gradients
- **Dark Mode Support**: Full compatibility with system appearance
- **Accessibility**: VoiceOver support and semantic labels
- **Haptic Feedback**: Tactile responses for enhanced interactions

## 🏗️ Technical Implementation

### Architecture
- **SwiftUI**: Modern declarative UI framework
- **SwiftData**: Local data persistence with @Model
- **@Observable**: Reactive state management
- **MVVM Pattern**: Clean separation of concerns
- **Service Layer**: Modular audio, transcription, and Live Activity services

### Key Components
- `JournalEntry`: SwiftData model for journal entries with computed properties
- `AudioRecorder`: AVAudioRecorder wrapper with real-time monitoring and pause/resume
- `TranscriptionService`: Speech framework integration with intelligent title generation
- `LiveActivityManager`: Dynamic Island and Live Activities management
- `AppState`: Centralized app state management with @Observable
- `VoiceCaptureView`: Main recording interface with audio-reactive animations
- `JournalTimelineView`: Timeline with native swipe actions and loading states

### File Structure
```
Voice Journal/
├── 📱 Views/
│   ├── Onboarding/           # Multi-step onboarding flow
│   ├── Recording/            # Voice capture interface
│   ├── Journal/              # Timeline and entry management
│   └── Main/                 # Tab navigation and splash
├── 🧩 Models/
│   └── JournalEntry.swift    # SwiftData model
├── 🔧 Utils/
│   ├── AudioRecorder.swift   # Audio recording service
│   ├── TranscriptionService.swift # Speech-to-text service
│   └── LiveActivityManager.swift # Dynamic Island service
├── 🔴 LiveActivities/
│   └── RecordingActivity.swift # Live Activity widget
└── 🎨 Extensions/
    └── View.swift            # SwiftUI extensions
```

## 🎯 User Experience Flow

### Example: Sarah's Journaling Session
1. **Opens app**: Sees welcoming splash screen and onboarding
2. **Sees inviting animation**: Audio-reactive interface prompts recording
3. **Taps to start**: Recording begins with real-time audio visualization
4. **Speaks naturally**: "Long day, but finally cracked that bug I've been fighting all week..."
5. **Pauses naturally**: Can pause/resume or hold to stop
6. **Shows transcribed text**: Intelligent title generation creates "Breakthrough After Stepping Back"
7. **Taps save**: Entry appears in timeline with success alert
8. **Timeline celebration**: Entry appears with smooth animation

## 🛠️ Getting Started

### Prerequisites
- iOS 17.0+
- Xcode 15.0+
- Swift 5.9+
- Physical device (for microphone access)

### Installation
1. **Clone the repository**
2. **Open in Xcode 15+**
3. **Build and run on iOS 17+ device**
4. **Grant microphone and speech recognition permissions**

### Permissions Required
- **Microphone Access**: For voice recording
- **Speech Recognition**: For audio transcription
- **Live Activities**: For Dynamic Island integration

## 🎨 Design Philosophy

The app focuses on creating a **premium, polished experience** that feels natural and delightful:

- **Voice-First**: Optimized for speaking rather than typing
- **Responsive**: Real-time feedback and animations that respond to voice
- **Beautiful**: Thoughtful design with personality and character
- **Intuitive**: Clear visual states and smooth transitions
- **Premium**: High-quality animations and professional UI elements

## 🚀 Advanced Features

### Audio-Reactive Interface
- Background circles that pulse with audio levels
- Button scaling based on voice intensity
- Dynamic wave visualization during recording
- Smooth transitions between recording states

### Intelligent Title Generation
- **Strategy 1**: Emotional content detection (I, I'm, excited, worried, etc.)
- **Strategy 2**: Meaningful phrase extraction (work, project, idea, etc.)
- **Strategy 3**: Smart first words with proper boundaries
- **Fallback**: Intelligent truncation with word boundary respect

### Live Activities Integration
- **Compact View**: Microphone icon and duration in Dynamic Island
- **Minimal View**: Simple microphone indicator
- **Expanded View**: Full recording details with audio level
- **Lock Screen**: Rich Live Activity widget with recording status

## 🔮 Future Enhancements

- **Cloud Sync**: iCloud integration for cross-device access
- **Export Functionality**: PDF and text export options
- **Voice Memo Playback**: Audio playback within entries
- **Advanced Search**: Full-text search and filtering
- **Themes & Customization**: Multiple color schemes and layouts
- **Widget Support**: Home screen widgets for quick access
- **Apple Watch**: Companion app for voice recording
- **Siri Integration**: Voice commands for journaling

## 📊 Performance & Quality

- **Optimized Animations**: 60fps smooth animations with proper timing
- **Memory Management**: Efficient audio file handling and cleanup
- **Error Recovery**: Graceful handling of permission denials and failures
- **Accessibility**: Full VoiceOver support and semantic labels
- **Dark Mode**: Complete dark mode compatibility
- **Responsive Design**: Adapts to different screen sizes and orientations

## 🤝 Contributing

This is a take-home project demonstrating modern iOS development practices with SwiftUI, SwiftData, and Live Activities. The codebase showcases:

- Clean architecture and separation of concerns
- Modern SwiftUI patterns and best practices
- Comprehensive error handling and user feedback
- Premium UI/UX design with thoughtful animations
- Full integration with iOS system features

---

Built with ❤️ using SwiftUI, SwiftData, and modern iOS development practices.

**Moment** - Where thoughts become memories, naturally.# Voice-Journal
