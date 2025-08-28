# Weather App - iOS & Android

A comprehensive weather application built for both iOS and Android platforms, following MVVM architecture and SOLID principles.

## Project Structure

```
task/
├── iOS-WeatherApp/          # iOS project (Swift + Storyboards)
├── Android-WeatherApp/      # Android project (Kotlin + Jetpack Compose)
├── README.md                # This file
└── SETUP_GUIDE.md          # Detailed setup instructions
```

## Features

- 🌅 **Splash Screen**: Beautiful animated splash screen with app branding
- 🏠 **Homepage**: City search with weather data retrieval
- 🌤️ **Weather Details**: Comprehensive weather information display
- ⭐ **Favorites**: Save and manage favorite cities
- 🔄 **Real-time Data**: Live weather data from OpenWeatherMap API
- 📱 **Cross-platform**: Native iOS and Android implementations

## Architecture

Both projects follow the **MVVM (Model-View-ViewModel)** architecture pattern:

- **Model**: Data models and API services
- **View**: UI components (Storyboards for iOS, Compose for Android)
- **ViewModel**: Business logic and state management

## Tech Stack

### iOS
- **Language**: Swift 5.0+
- **UI Framework**: UIKit + Storyboards
- **Architecture**: MVVM with Combine
- **Dependency Injection**: Manual DI
- **Testing**: XCTest framework

### Android
- **Language**: Kotlin
- **UI Framework**: Jetpack Compose
- **Architecture**: MVVM with StateFlow
- **Dependency Injection**: Hilt
- **Testing**: JUnit + Espresso

## Prerequisites

Before running these apps, make sure you have:

### For iOS Development
- **macOS** with **Xcode** 14.0+
- **iOS Simulator** or physical iOS device
- **OpenWeatherMap API Key**

### For Android Development
- **Android Studio** Arctic Fox or later
- **Android SDK** (API level 24+)
- **Android Emulator** or physical Android device
- **OpenWeatherMap API Key**

## Quick Start

### 1. Get OpenWeatherMap API Key
- Visit [OpenWeatherMap](https://openweathermap.org/api)
- Sign up for a free account
- Get your API key

### 2. iOS Setup
```bash
cd iOS-WeatherApp
# Open WeatherApp.xcodeproj in Xcode
# Update API key in WeatherService.swift
# Build and run
```

### 3. Android Setup
```bash
cd Android-WeatherApp
# Open in Android Studio
# Update API key in WeatherService.kt
# Sync Gradle and run
```

## Detailed Setup

See [SETUP_GUIDE.md](SETUP_GUIDE.md) for comprehensive setup instructions.

## Testing

### iOS Tests
```bash
cd iOS-WeatherApp
# Run tests in Xcode: Cmd+U
```

### Android Tests
```bash
cd Android-WeatherApp
./gradlew test          # Unit tests
./gradlew connectedCheck # Instrumented tests
```

## Project Requirements Met

✅ **MVVM Architecture**: Both projects implement MVVM pattern  
✅ **iOS**: Swift with Storyboards  
✅ **Android**: Jetpack Compose  
✅ **SOLID Principles**: Applied throughout both codebases  
✅ **Dependency Injection**: Manual DI (iOS), Hilt (Android)  
✅ **Unit Tests**: Comprehensive test coverage  
✅ **Multiple Screens**: Splash, Home, Weather Detail  
✅ **View Lifecycle**: Proper lifecycle management  

## API Integration

Both apps integrate with OpenWeatherMap API:
- **Endpoint**: `https://api.openweathermap.org/data/2.5/weather`
- **Authentication**: API key in request parameters
- **Data**: Current weather conditions, temperature, descriptions

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests for new functionality
5. Submit a pull request

## License

This project is licensed under the MIT License.
