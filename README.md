# 🌤️ Weather App

A beautiful, modern Flutter weather application with glassmorphism design and smooth animations. Get real-time weather information for any city or your current location with an elegant, user-friendly interface.

## ✨ Features

- **🎨 Modern UI Design**: Glassmorphism interface with purple gradient backgrounds
- **📍 Location Services**: Automatic weather detection based on your current location
- **🔍 City Search**: Search for weather information in any city worldwide
- **🌡️ Comprehensive Weather Data**: 
  - Current temperature and "feels like" temperature
  - Weather conditions and descriptions
  - Humidity levels
  - Wind speed
  - Atmospheric pressure
- **🎭 Smooth Animations**: Beautiful onboarding screen with custom weather icon animations
- **📱 Cross-Platform**: Runs on Android, iOS, and Web
- **🖼️ Weather Icons**: Real-time weather icons from OpenWeatherMap API
- **🛡️ Error Handling**: Robust error handling with user-friendly messages

## 📱 Screenshots

### Onboarding Screen
- Welcome screen with animated weather icon
- Smooth transitions and modern typography
- Feature highlights with glassmorphism effects

### Weather Screen
- Real-time weather display with glassmorphism cards
- Beautiful temperature visualization
- Comprehensive weather details
- Search functionality for any city

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (3.9.0 or higher)
- Dart SDK
- Android Studio / VS Code
- An OpenWeatherMap API key

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/Lasara2001/Weather-App.git
   cd Weather-App
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Get your API Key**
   - Visit [OpenWeatherMap](https://openweathermap.org/api)
   - Sign up for a free account
   - Get your API key from the dashboard

4. **Configure API Key**
   - Open `lib/services/weather_service.dart`
   - Replace the placeholder API key with your actual key:
   ```dart
   static const String _apiKey = 'YOUR_API_KEY_HERE';
   ```

5. **Run the app**
   ```bash
   flutter run
   ```

## 🏗️ Project Structure

```
lib/
├── main.dart                 # App entry point
├── models/
│   └── weather.dart         # Weather data model
├── services/
│   └── weather_service.dart # API service and location handling
└── screens/
    ├── onboarding_screen.dart # Welcome screen with animations
    └── weather_screen.dart    # Main weather display screen
```

## 🔧 Dependencies

- **http**: ^1.1.0 - For API calls to OpenWeatherMap
- **geolocator**: ^10.1.0 - For location services
- **permission_handler**: ^11.0.1 - For handling location permissions

## 🌐 API Integration

This app uses the [OpenWeatherMap API](https://openweathermap.org/api) to fetch real-time weather data. The API provides:

- Current weather conditions
- Weather icons
- Temperature data
- Wind and humidity information
- Atmospheric pressure

## 🎨 Design Features

### Glassmorphism UI
- Frosted glass effect with backdrop blur
- Semi-transparent elements with subtle borders
- Layered depth with shadows and gradients

### Color Scheme
- Primary: Purple gradient (#8B5FBF to #6A4C93)
- Accent: White with various opacity levels
- Background: Dynamic purple gradients

### Animations
- Custom weather icon painter with mathematical precision
- Smooth screen transitions
- Loading states with elegant spinners

## 📱 Platform Support

- ✅ Android
- ✅ iOS
- ✅ Web
- ✅ Windows
- ✅ macOS
- ✅ Linux

## 🔐 Permissions

### Android
- `ACCESS_FINE_LOCATION` - For precise location detection
- `ACCESS_COARSE_LOCATION` - For approximate location detection
- `INTERNET` - For API calls

### iOS
- Location services permissions handled automatically by geolocator package

## 🛠️ Build and Deploy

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
flutter build web
```

## 🐛 Troubleshooting

### Common Issues

1. **Location Permission Denied**
   - Ensure location services are enabled on your device
   - Grant location permissions when prompted

2. **API Key Issues**
   - Verify your OpenWeatherMap API key is valid
   - Check that the API key is correctly placed in `weather_service.dart`

3. **Network Connectivity**
   - Ensure your device has internet connectivity
   - Check firewall settings if testing on emulator

4. **Build Issues**
   - Run `flutter clean` and `flutter pub get`
   - Ensure Flutter SDK is up to date

## 🤝 Contributing

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📝 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 👤 Author

**Lasara2001**
- GitHub: [@Lasara2001](https://github.com/Lasara2001)

## 🙏 Acknowledgments

- [OpenWeatherMap](https://openweathermap.org/) for providing the weather API
- [Flutter](https://flutter.dev/) for the amazing framework
- The Flutter community for inspiration and support

## 🔮 Future Enhancements

- [ ] 7-day weather forecast
- [ ] Weather alerts and notifications
- [ ] Multiple location favorites
- [ ] Dark/Light theme toggle
- [ ] Weather maps integration
- [ ] Offline mode with cached data
- [ ] Widget support for home screen

---

Made with ❤️ using Flutter
