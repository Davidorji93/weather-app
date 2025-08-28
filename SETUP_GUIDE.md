# Weather App Setup Guide

This guide provides detailed instructions for setting up and running both the iOS and Android weather applications.

## Prerequisites

### Required Software

#### For iOS Development
- **macOS** (required for Xcode)
- **Xcode** 14.0 or later
- **iOS Simulator** or physical iOS device
- **OpenWeatherMap API Key**

#### For Android Development
- **Android Studio** Arctic Fox or later
- **Android SDK** (API level 24 or higher)
- **Android Emulator** or physical Android device
- **OpenWeatherMap API Key**

### Getting OpenWeatherMap API Key

1. Visit [OpenWeatherMap](https://openweathermap.org/api)
2. Sign up for a free account
3. Navigate to "My API Keys" section
4. Copy your API key

## iOS Project Setup

### 1. Open Project in Xcode

```bash
cd iOS-WeatherApp
open WeatherApp.xcodeproj
```

### 2. Configure API Key

1. Open `WeatherApp/Services/WeatherService.swift`
2. Replace `"YOUR_API_KEY_HERE"` with your actual API key
3. Save the file

### 3. Configure Project Settings

1. Select the project in the navigator
2. Choose your development team
3. Ensure bundle identifier is unique
4. Set deployment target (iOS 14.0+ recommended)

### 4. Build and Run

1. Select a simulator or device
2. Press `Cmd + R` or click the Run button
3. The app should launch with the splash screen

### 5. Running Tests

1. Press `Cmd + U` to run all tests
2. View test results in the Test navigator

## Android Project Setup

### 1. Open Project in Android Studio

1. Launch Android Studio
2. Select "Open an existing project"
3. Navigate to `Android-WeatherApp` folder
4. Click "OK"

### 2. Configure API Key

1. Open `app/src/main/java/com/weatherapp/data/service/WeatherService.kt`
2. Replace `"YOUR_API_KEY_HERE"` with your actual API key
3. Save the file

### 3. Sync Project

1. Click "Sync Now" when prompted
2. Wait for Gradle sync to complete
3. Ensure all dependencies are resolved

### 4. Configure Emulator

1. Open AVD Manager (Tools > AVD Manager)
2. Create a new virtual device if needed
3. Select API level 24 or higher

### 5. Build and Run

1. Select your emulator or device
2. Click the Run button (green play icon)
3. The app should launch with the splash screen

### 6. Running Tests

```bash
# Unit tests
./gradlew test

# Instrumented tests
./gradlew connectedCheck
```

## Project Structure

### iOS Project Structure
```
iOS-WeatherApp/
├── WeatherApp/
│   ├── Models/
│   │   └── WeatherData.swift
│   ├── Services/
│   │   ├── WeatherService.swift
│   │   └── StorageService.swift
│   ├── ViewModels/
│   │   └── WeatherViewModel.swift
│   ├── Views/
│   │   ├── SplashViewController.swift
│   │   └── HomeViewController.swift
│   └── Resources/
│       ├── Main.storyboard
│       └── LaunchScreen.storyboard
├── WeatherAppTests/
└── WeatherApp.xcodeproj
```

### Android Project Structure
```
Android-WeatherApp/
├── app/
│   ├── src/main/
│   │   ├── java/com/weatherapp/
│   │   │   ├── data/
│   │   │   │   ├── model/
│   │   │   │   │   └── WeatherData.kt
│   │   │   │   └── service/
│   │   │   │       └── WeatherService.kt
│   │   │   └── presentation/
│   │   │       ├── screen/
│   │   │       │   ├── SplashScreen.kt
│   │   │       │   └── HomeScreen.kt
│   │   │       └── viewmodel/
│   │   │           └── WeatherViewModel.kt
│   │   └── res/
│   └── build.gradle
└── build.gradle
```

## Architecture Overview

### MVVM Pattern
Both projects implement the MVVM (Model-View-ViewModel) architecture:

- **Model**: Data structures and business logic
- **View**: UI components and user interactions
- **ViewModel**: State management and business logic coordination

### SOLID Principles
1. **Single Responsibility**: Each class has one reason to change
2. **Open/Closed**: Open for extension, closed for modification
3. **Liskov Substitution**: Derived classes can substitute base classes
4. **Interface Segregation**: Clients don't depend on unused interfaces
5. **Dependency Inversion**: High-level modules don't depend on low-level modules

### Dependency Injection
- **iOS**: Manual dependency injection through initializers
- **Android**: Hilt framework for automatic dependency injection

## Testing

### iOS Testing
- **Framework**: XCTest
- **Coverage**: Models, Services, ViewModels
- **Mocking**: Protocol-based mocking for services

### Android Testing
- **Framework**: JUnit + Espresso
- **Coverage**: Data models, ViewModels, UI components
- **Mocking**: MockK for Kotlin mocking

## Common Issues and Solutions

### iOS Issues

#### Build Errors
- **Signing Issues**: Ensure development team is selected
- **Bundle Identifier**: Make sure it's unique
- **Deployment Target**: Check iOS version compatibility

#### Runtime Errors
- **API Key**: Verify API key is correctly set
- **Network**: Check internet connection
- **Simulator**: Restart simulator if needed

### Android Issues

#### Gradle Sync Issues
- **Dependencies**: Check internet connection
- **Version Conflicts**: Update Gradle version
- **SDK**: Ensure Android SDK is properly configured

#### Build Errors
- **API Level**: Check minSdk and targetSdk
- **Dependencies**: Verify all dependencies are resolved
- **Kotlin Version**: Ensure Kotlin version compatibility

#### Runtime Errors
- **API Key**: Verify API key is correctly set
- **Permissions**: Check internet permission in manifest
- **Emulator**: Restart emulator if needed

## Performance Optimization

### iOS
- Use Combine for reactive programming
- Implement proper memory management
- Optimize storyboard loading

### Android
- Use StateFlow for state management
- Implement proper lifecycle management
- Optimize Compose recomposition

## Deployment

### iOS App Store
1. Configure signing and provisioning
2. Set build configuration to Release
3. Archive the project
4. Upload to App Store Connect

### Android Play Store
1. Configure signing configuration
2. Set build variant to Release
3. Generate signed APK/Bundle
4. Upload to Google Play Console

## Support and Troubleshooting

### Getting Help
1. Check this setup guide
2. Review project documentation
3. Check Xcode/Android Studio logs
4. Search for similar issues online

### Common Debugging Steps
1. Clean build folder
2. Reset simulator/emulator
3. Check console logs
4. Verify API key and network connectivity

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests for new functionality
5. Submit a pull request

## License

This project is licensed under the MIT License.
