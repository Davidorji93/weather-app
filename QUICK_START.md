# Quick Start Guide

## 🚀 Get Started in 5 Minutes

### Prerequisites
- **OpenWeatherMap API Key** (get one at [openweathermap.org](https://openweathermap.org/api))
- **iOS**: Xcode 14.0+ (macOS only)
- **Android**: Android Studio Arctic Fox+

## 📱 iOS Project

### 1. Open Project
```bash
cd iOS-WeatherApp
open WeatherApp.xcodeproj
```

### 2. Add API Key
- Open `WeatherApp/Services/WeatherService.swift`
- Replace `"YOUR_API_KEY_HERE"` with your actual API key

### 3. Run App
- Select iOS Simulator
- Press `Cmd + R`
- App launches with splash screen!

## 🤖 Android Project

### 1. Open Project
- Launch Android Studio
- Open `Android-WeatherApp` folder
- Wait for Gradle sync

### 2. Add API Key
- Open `app/src/main/java/com/weatherapp/data/service/WeatherService.kt`
- Replace `"YOUR_API_KEY_HERE"` with your actual API key

### 3. Run App
- Select Android Emulator
- Click Run button (▶️)
- App launches with splash screen!

## 🧪 Run Tests

### iOS Tests
```bash
# In Xcode: Cmd + U
```

### Android Tests
```bash
./gradlew test          # Unit tests
./gradlew connectedCheck # Instrumented tests
```

## 📁 Project Structure

```
task/
├── iOS-WeatherApp/          # Swift + Storyboards
│   ├── Models/              # Data models
│   ├── Services/            # API & Storage
│   ├── ViewModels/          # Business logic
│   └── Views/               # UI Controllers
├── Android-WeatherApp/      # Kotlin + Compose
│   ├── data/                # Data layer
│   ├── presentation/        # UI & ViewModels
│   └── domain/              # Business logic
└── README.md                # Full documentation
```

## 🔧 Troubleshooting

### Common Issues
- **API Key**: Ensure it's correctly set in both projects
- **Build Errors**: Clean build folder and restart IDE
- **Network**: Check internet connection and API key validity

### Need Help?
- Check `SETUP_GUIDE.md` for detailed instructions
- Review console logs for error messages
- Verify OpenWeatherMap API key is active

## ✨ Features Implemented

✅ **MVVM Architecture** - Both projects  
✅ **iOS**: Swift + Storyboards  
✅ **Android**: Kotlin + Jetpack Compose  
✅ **SOLID Principles** - Applied throughout  
✅ **Dependency Injection** - Manual (iOS), Hilt (Android)  
✅ **Unit Tests** - Comprehensive coverage  
✅ **Multiple Screens** - Splash, Home, Weather Detail  
✅ **View Lifecycle** - Proper management  

## 🎯 Next Steps

1. **Customize UI**: Modify colors, fonts, and layouts
2. **Add Features**: Implement more weather details
3. **Enhance Testing**: Add more test cases
4. **Deploy**: Prepare for App Store/Play Store

## 📚 Documentation

- **README.md** - Project overview and features
- **SETUP_GUIDE.md** - Detailed setup instructions
- **QUICK_START.md** - This quick start guide

Happy coding! 🌟
