# ZoomBoom - AI-Powered Content Analysis Platform

## Project Overview
ZoomBoom is a Flutter application that provides AI-powered video content analysis for social media platforms. The app analyzes uploaded videos using OpenAI's GPT-4 Vision API to provide insights, analytics, and improvement suggestions for content creators.

## Project Setup Guide

### System Requirements
- **Flutter SDK**: ^3.5.3
- **Dart SDK**: Latest stable version
- **IDE**: VS Code (recommended) or Android Studio
- **Git**: Latest version
- **iOS**: Xcode (for Mac users)
- **Android**: Android Studio with Android SDK

### Development Environment Setup

1. **Install Flutter SDK**
   ```bash
   # Clone Flutter repository
   git clone https://github.com/flutter/flutter.git
   
   # Add Flutter to your PATH (add to your shell profile for permanence)
   export PATH="$PATH:[PATH_TO_FLUTTER_GIT_DIRECTORY]/flutter/bin"
   
   # Verify installation
   flutter doctor
   ```

2. **Clone the Repository**
   ```bash
   git clone https://github.com/AhsanLabsTech/Zoomboom.git
   cd zoomboom
   ```

3. **Install Dependencies**
   ```bash
   flutter pub get
   ```

4. **Setup IDE**
   - Install Flutter and Dart plugins for your IDE
   - Set up the Flutter SDK path in your IDE
   - Enable Flutter development features

### Running the Application

#### Development Mode
```bash
# Debug mode
flutter run -t lib/main_dev.dart --flavor dev

# Release mode
flutter run -t lib/main_dev.dart --flavor dev --release
```

#### Production Mode
```bash
# Debug mode
flutter run -t lib/main_prod.dart --flavor prod

# Release mode
flutter run -t lib/main_prod.dart --flavor prod --release
```

### VS Code Launch Configurations
The project includes predefined launch configurations in VS Code:
- `ZoomBoom dev debug`: Run app in development mode with debugging   
- `ZoomBoom dev release`: Run app in development mode as release  
- `ZoomBoom prod debug`: Run app in production mode with debugging
- `ZoomBoom prod release`: Run app in production mode as release

## AI Content Analysis System

### Overview
The ZoomBoom app features a sophisticated AI-powered content analysis system that processes uploaded videos to provide creators with actionable insights for improving their social media content performance.

### How It Works

#### 1. Video Processing Pipeline
The analysis system follows a multi-step process:

1. **Video Upload**: Users upload videos through the app interface
2. **Frame Extraction**: The system extracts frames every 2 seconds from the video using `video_thumbnail` package
3. **AI Scene Analysis**: Each frame is analyzed using OpenAI's GPT-4 Vision API
4. **Final Analysis**: All scene data is combined for comprehensive video analysis
5. **Data Storage**: Results are stored in Supabase database

#### 2. AI Analysis Components

##### Scene Analysis
- **Model**: GPT-4 Vision (gpt-4o-mini-2024-07-18)
- **Input**: Individual video frames (JPEG format)
- **Output**: Structured JSON with:
  - `scene_description`: Detailed visual description of the scene
  - `visible_text`: Any on-screen text found in the frame

##### Final Video Analysis
- **Model**: GPT-4 Vision (gpt-4o-mini-2024-07-18)
- **Input**: Combined scene descriptions, video metadata, and user preferences
- **Output**: Comprehensive analysis including:
  - Caption suggestions
  - Optimized hashtags
  - Performance analytics
  - Improvement recommendations

#### 3. Analytics Metrics
The system provides 16 key performance indicators:

- **Virality Potential**: 0-100 score for viral potential
- **Click Rate**: Expected click-through percentage
- **Trending Sound**: 0-10 score for audio trendiness
- **Engagement Metrics**: Predicted shares, likes, views, comments
- **Quality Scores**: Comment quality, emotional appeal, shareability
- **Performance Metrics**: Save rate, watch time, view duration
- **Content Quality**: Caption quality, cohesion, emotional strength

#### 4. Improvement Categories
Five strategic improvement areas:

- **Discovery**: SEO and visibility optimization
- **Engagement**: User interaction enhancement
- **Sharing & Reach**: Viral spread optimization
- **Retention**: Viewer retention strategies
- **Conversion**: Goal achievement optimization

### Technical Architecture

#### AI Service Layer
```dart
// Core AI analysis service
class GoViralAIVideoImpl implements GoViralAI {
  Future<FinalVideoAnalysisResult> analyzeVideo({
    required File videoFile,
    required String videoTitle,
    required List<String> providedHashtags,
    required String socialApp,
    required String audience,
    required String goal,
  });
}
```

#### OpenAI Integration
- **API Endpoint**: Custom OpenAI API endpoint for structured outputs
- **Token Pricing**: 
  - Input: $0.00000015 per token
  - Output: $0.0000006 per token
  - Search: $0.0275 per token
- **Response Format**: Structured JSON with schema validation

#### Video Processing
- **Frame Extraction**: Every 2 seconds using `video_thumbnail`
- **Image Encoding**: Base64 data URI conversion for API transmission
- **Temporary Storage**: Local session-based frame storage
- **Memory Management**: Automatic cleanup of temporary files

## Supabase Integration

### Database Architecture

#### Core Tables

##### 1. Users Table (`users`)
```sql
- id: UUID (Primary Key)
- created_at: Timestamp
- first_name: Text
- last_name: Text
- email: Text
```

##### 2. Content Table (`content`)
```sql
- id: UUID (Primary Key)
- user_id: UUID (Foreign Key to users.id)
- video_url: Text
- virality_score: Decimal
- video_caption: Text
- video_hashtags: Text (comma-separated)
- audience: Text
- goal: Text
- created_at: Timestamp
```

##### 3. Content Analytics Table (`content_analytics`)
```sql
- id: UUID (Primary Key)
- content_id: UUID (Foreign Key to content.id)
- key: Text (analytics metric name)
- value: Text (analytics value)
- created_at: Timestamp
```

##### 4. Content Improvements Table (`content_improvements`)
```sql
- id: UUID (Primary Key)
- content_id: UUID (Foreign Key to content.id)
- key: Text (improvement category)
- value: Text (improvement suggestion)
- created_at: Timestamp
```

### Data Flow

#### 1. Content Upload Process
```dart
// 1. User uploads video with metadata
// 2. AI analysis generates results
// 3. Data is structured and stored in Supabase

await _supabase.from('content').insert({
  'user_id': userId,
  'video_url': videoUrl,
  'virality_score': 0,
  'video_caption': caption,
  'video_hashtags': hashtags.join(','),
  'audience': audience,
  'goal': goal,
});

// 4. Analytics data stored
await _supabase.from('content_analytics').insert(analyticsData);

// 5. Improvement suggestions stored
await _supabase.from('content_improvements').insert(improvementsData);
```

#### 2. Data Retrieval
```dart
// Fetch user's content
final contentRes = await _supabase
    .from('content')
    .select()
    .eq('user_id', userId);

// Fetch analytics for specific content
final analyticsRes = await _supabase
    .from('content_analytics')
    .select()
    .eq('content_id', contentId);

// Fetch improvements for specific content
final improvementsRes = await _supabase
    .from('content_improvements')
    .select()
    .eq('content_id', contentId);
```

### Authentication & Security

#### Supabase Auth Integration
- **OAuth Providers**: Google Sign-In, Apple Sign-In
- **User Management**: Automatic user creation and profile management
- **Row Level Security**: User-specific data access
- **Token Management**: Secure authentication token handling

#### Data Access Patterns
```dart
// Get current authenticated user
final userId = _supabase.auth.currentUser?.id;

// Ensure user can only access their own data
final user = await _supabase
    .from('users')
    .select()
    .eq('id', userId)
    .single();
```

### Environment Configuration

#### Development Environment
```dart
const envConfig = EnvConfig(
  appName: 'ZoomBoom (Dev)',
  flavor: AppFlavors.dev,
  baseUrl: 'https://frfdghbluynkznqzqzki.supabase.co',
  anonKey: 'dev_anon_key_here',
  // ... other config
);
```

#### Production Environment
```dart
const envConfig = EnvConfig(
  appName: 'ZoomBoom',
  flavor: AppFlavors.prod,
  baseUrl: 'https://emjijcniipcmexesvtnw.supabase.co',
  anonKey: 'prod_anon_key_here',
  // ... other config
);
```

## Code Quality
The project uses GitHub Actions for automated code quality checks:
- Code formatting (dart format)
- Static code analysis (flutter analyze)
- These checks run automatically on pull requests

## Troubleshooting
1. If you encounter build errors:
   ```bash
   flutter clean
   flutter pub get
   flutter run
   ```

2. For iOS build issues:
   ```bash
   cd ios
   pod install
   cd ..
   ```

3. For Android build issues:
   - Ensure your Android SDK is properly configured
   - Check that all required Android SDK components are installed
   - Verify that your Flutter environment is properly set up with `flutter doctor`

4. For Supabase connection issues:
   - Verify environment configuration in `main_dev.dart` or `main_prod.dart`
   - Check network connectivity and firewall settings
   - Ensure Supabase project is active and accessible

5. For AI analysis issues:
   - Verify OpenAI API key configuration
   - Check video file format and size limits
   - Monitor API rate limits and quotas

## Performance Considerations

### Video Processing
- **Frame Extraction**: Optimized for 2-second intervals
- **Image Quality**: JPEG format with 90% quality for API transmission
- **Memory Usage**: Temporary frame storage with automatic cleanup

### Database Optimization
- **Indexing**: Foreign key relationships for efficient queries
- **Batch Operations**: Bulk insert for analytics and improvements data
- **Connection Pooling**: Supabase client connection management

### AI API Efficiency
- **Structured Outputs**: JSON schema validation for consistent responses
- **Batch Processing**: Multiple frames analyzed in sequence
- **Error Handling**: Graceful fallback for failed API calls

## Future Enhancements

### Planned Features
- **Transcript Analysis**: Audio-to-text integration for enhanced insights
- **Trend Analysis**: Historical performance tracking and trend prediction
- **A/B Testing**: Content variation testing and optimization
- **Social Media Integration**: Direct posting to platforms
- **Advanced Analytics**: Machine learning-based performance prediction

### Technical Improvements
- **Caching Layer**: Redis integration for improved performance
- **Background Processing**: Queue-based video analysis
- **Real-time Updates**: WebSocket integration for live progress updates
- **Multi-language Support**: Internationalization and localization
- **Offline Mode**: Local analysis capabilities for basic insights






/// firebase notification add (https://firebase.google.com/docs/flutter/setup?platform=ios) , https://www.youtube.com/watch?v=vR2q7at97Cs
// open terminal and write 'flutter pub add firebas_core' , 'flutter pub add firebase_core' , 'flutter pub add firebase_messaging' ,
// 'flutter pub add flutter_local_notifications' , 'firebase_login' , 'dart pub global activate flutterfire_cli' , 'flutterfire configure'
// and add configurations: select project and select platform(ios)
// if all true create GoogleService-Info.plist page
// after regulation apple developer account 
// open firebase > Project settings > Cloud Messaging > add 2 APNs auth key after upload file and add apple developer Key ID and Team ID
// after open xCode > Runner > Signing & capabilities > click +capability > search 'push notifications' and click > search 'background modes' 
// and click turn on remote notifications
// open page for notification service and write codes
// after open xCode > Runner > AppDelegate and import flutter_local_notifications and add conficurations
// open page for firebase messaging service and write codes
// add code in app_runner page 42-51