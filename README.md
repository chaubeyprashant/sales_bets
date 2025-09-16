# Sales Bets - Flutter Application

A revolutionary betting platform inspired by FanDuel for business challenges, where users can win money or rewards but never lose their stake.

## 🚀 Features

### Core Features
- **No-Loss Betting System**: Users can only win or have their stake returned - never lose money
- **Business Challenge Events**: Teams compete on various business milestones and objectives
- **Live Streaming**: Watch teams in action with integrated live streaming capabilities
- **Team Following**: Follow your favorite teams and receive notifications
- **Real-time Chat**: Engage with other users during live streams
- **Achievement System**: Unlock badges and achievements for various activities

### Technical Features
- **Firebase Integration**: Authentication, Firestore, Storage, and Cloud Messaging
- **Modern UI/UX**: Clean, intuitive design with dark/light mode support
- **State Management**: Riverpod for efficient state management
- **Responsive Design**: Works across different screen sizes
- **Real-time Updates**: Live data synchronization using Firestore

## 🏗️ Architecture

### Project Structure
```
lib/
├── constants/          # App constants and configuration
├── models/            # Data models (User, Team, Event, Bet, Stream)
├── providers/         # State management with Riverpod
├── screens/           # UI screens
│   ├── auth/         # Authentication screens
│   ├── home/         # Home dashboard
│   ├── teams/        # Teams and profiles
│   ├── streams/      # Live streaming
│   ├── events/       # Event details
│   └── betting/      # Betting interface
├── services/          # Business logic and API calls
├── widgets/           # Reusable UI components
└── main.dart         # App entry point
```

### Key Technologies
- **Flutter**: Cross-platform mobile development
- **Firebase**: Backend services (Auth, Firestore, Storage, FCM)
- **Riverpod**: State management and dependency injection
- **GoRouter**: Navigation and routing
- **Material Design 3**: Modern UI components

## 🎯 Core Concepts

### No-Loss Betting
The unique selling point of Sales Bets is that users can never lose their stake:
- Users place bets on business challenges
- If the team succeeds, users win rewards
- If the team fails, users get their stake back (no loss)
- This creates a risk-free environment for engagement

### Business Challenges
Teams compete on various business objectives:
- Sales targets and revenue goals
- Customer acquisition milestones
- Product development achievements
- Market expansion targets
- Innovation challenges

### Live Streaming
- Teams can broadcast their progress
- Real-time chat during streams
- Viewer engagement and interaction
- Stream sharing capabilities

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (3.6.1 or higher)
- Dart SDK
- Firebase project setup
- Android Studio / VS Code

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd sales_bets
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Firebase Setup**
   - Create a Firebase project
   - Enable Authentication, Firestore, Storage, and Cloud Messaging
   - Download and configure `google-services.json` (Android) and `GoogleService-Info.plist` (iOS)
   - Update `lib/firebase_options.dart` with your Firebase configuration

4. **Run the app**
   ```bash
   flutter run
   ```

## 📱 Screenshots

### Onboarding
- Welcome screens explaining the no-loss concept
- Feature highlights and benefits
- Smooth animations and transitions

### Home Dashboard
- Live events and challenges
- Trending teams
- Live streams
- User stats and achievements

### Authentication
- Email/password registration and login
- Social authentication (Google)
- Secure user management

### Teams & Events
- Team profiles with performance stats
- Event details and betting interface
- Live streaming integration

## 🔧 Configuration

### Firebase Configuration
Update the Firebase configuration in `lib/firebase_options.dart`:

```dart
static const FirebaseOptions web = FirebaseOptions(
  apiKey: 'your-api-key',
  appId: 'your-app-id',
  messagingSenderId: 'your-sender-id',
  projectId: 'your-project-id',
  // ... other configuration
);
```

### Environment Variables
Create a `.env` file for sensitive configuration:
```
FIREBASE_API_KEY=your_api_key
FIREBASE_PROJECT_ID=your_project_id
```

## 🧪 Testing

Run the test suite:
```bash
flutter test
```

Run with coverage:
```bash
flutter test --coverage
```

## 📦 Build

### Android
```bash
flutter build apk --release
```

### iOS
```bash
flutter build ios --release
```

### Web
```bash
flutter build web --release
```

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests if applicable
5. Submit a pull request

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 🎯 Future Enhancements

- [ ] Advanced analytics and insights
- [ ] Social features and team collaboration
- [ ] Advanced betting options and strategies
- [ ] Mobile app store deployment
- [ ] Web platform expansion
- [ ] AI-powered recommendations
- [ ] Advanced streaming features

## 📞 Support

For support and questions:
- Create an issue in the repository
- Contact the development team
- Check the documentation

---

**Sales Bets** - Where business meets betting, and everyone wins! 🎉