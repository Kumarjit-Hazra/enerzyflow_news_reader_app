# Enerzyflow News Reader App

A modern Flutter news reader application that fetches and displays news articles from the NewsAPI. Built with clean architecture, BLoC state management, and offline support.

## Features

### 🏠 Home Screen
- **News Feed**: Displays a list of top headlines with beautiful article cards
- **Search Functionality**: Search articles by keywords with real-time results
- **Pull-to-Refresh**: Swipe down to refresh the news feed
- **Offline Support**: Load cached articles when offline

### 📰 Article Detail Screen
- **Full Article View**: Complete article content with rich formatting
- **Read More Button**: Opens the full article in the browser
- **Beautiful UI**: Modern design with smooth animations

### 🔍 Search & Filter
- **Smart Search**: Search across all available articles
- **Real-time Results**: Instant search results as you type
- **Clear Search**: Easy way to return to top headlines

### 💾 Offline Capabilities
- **Local Caching**: Articles are automatically cached for offline viewing
- **Shared Preferences**: Uses Flutter's shared_preferences for local storage
- **Fallback Loading**: Automatically loads cached articles if API fails

## Technical Architecture

### State Management
- **BLoC Pattern**: Clean separation of business logic and UI
- **Event-Driven**: Reactive architecture with event handling
- **State Management**: Efficient state updates and UI rebuilding

### Dependencies
- **flutter_bloc**: State management solution
- **http**: HTTP client for API requests
- **shared_preferences**: Local storage for caching
- **url_launcher**: Opening URLs in browser
- **cached_network_image**: Efficient image loading and caching
- **pull_to_refresh**: Pull-to-refresh functionality
- **intl**: Internationalization and date formatting

### Project Structure
```
lib/
├── blocs/           # Business Logic Components
│   ├── news_bloc.dart
│   ├── news_event.dart
│   └── news_state.dart
├── models/          # Data Models
│   └── article.dart
├── screens/         # UI Screens
│   ├── home_screen.dart
│   └── article_detail_screen.dart
├── services/        # API and Business Services
│   └── news_service.dart
├── widgets/         # Reusable UI Components
│   ├── article_card.dart
│   ├── search_bar_widget.dart
│   └── loading_widget.dart
└── main.dart        # App Entry Point
```

## API Integration

### NewsAPI
- **Endpoint**: `https://newsapi.org/v2/`
- **Top Headlines**: `/top-headlines?country=us&apiKey=YOUR_API_KEY`
- **Search**: `/everything?q=QUERY&apiKey=YOUR_API_KEY`
- **Rate Limits**: 1000 requests per day (free tier)

### Error Handling
- **Network Errors**: Graceful fallback to cached articles
- **API Errors**: User-friendly error messages
- **Rate Limiting**: Proper handling of API quotas

## Getting Started

### Prerequisites
- Flutter SDK (3.8.1 or higher)
- Dart SDK
- Android Studio / VS Code
- Android/iOS device or emulator

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd enerzyflow_news_reader_app
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Configure API Key**
   - Open `lib/services/news_service.dart`
   - Replace `YOUR_API_KEY` with your NewsAPI key
   - Get your API key from [NewsAPI](https://newsapi.org/)

4. **Run the app**
   ```bash
   flutter run
   ```

### Configuration

#### Android Permissions
The app automatically includes necessary permissions:
- `INTERNET`: For API requests
- `ACCESS_NETWORK_STATE`: For network status checking

#### iOS Configuration
No additional configuration required for iOS.

## Usage

### Loading Articles
- App automatically loads top headlines on startup
- Pull down to refresh the feed
- Tap the offline pin icon to load cached articles

### Searching
- Use the search bar to find specific articles
- Search results appear in real-time
- Clear search to return to top headlines

### Reading Articles
- Tap any article card to view details
- Use the "Read Full Article" button to open in browser
- Swipe back to return to the feed

## Features in Detail

### Article Cards
- **Rich Content**: Title, description, image, source, and date
- **Smart Formatting**: Automatic date formatting (e.g., "2h ago", "Yesterday")
- **Image Handling**: Placeholder images for missing content
- **Responsive Design**: Adapts to different screen sizes

### Search Experience
- **Instant Results**: Search as you type
- **Smart Filtering**: Filters out invalid articles
- **Clear Indication**: Visual feedback for search state

### Offline Mode
- **Automatic Caching**: Articles cached after each successful fetch
- **Fallback Loading**: Seamless offline experience
- **Storage Management**: Efficient use of device storage

## Performance Optimizations

### Image Loading
- **Cached Network Images**: Efficient image caching
- **Placeholder Images**: Loading states for better UX
- **Error Handling**: Graceful fallbacks for failed images

### State Management
- **Efficient Rebuilds**: Only rebuilds necessary UI components
- **Memory Management**: Proper disposal of resources
- **Event Handling**: Optimized event processing

### Network Requests
- **Error Handling**: Comprehensive error handling
- **Retry Logic**: Automatic fallback to cached data
- **Rate Limiting**: Respects API rate limits

## Testing

### Widget Tests
- Test individual UI components
- Verify proper state management
- Ensure error handling works correctly

### Integration Tests
- Test complete user flows
- Verify API integration
- Test offline functionality

## Deployment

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

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests if applicable
5. Submit a pull request

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Support

For support and questions:
- Create an issue in the repository
- Contact the development team
- Check the documentation

## Acknowledgments

- **NewsAPI**: For providing the news data
- **Flutter Team**: For the amazing framework
- **BLoC Community**: For state management patterns

---

**Built with ❤️ using Flutter and BLoC**
