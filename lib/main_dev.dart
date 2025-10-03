import 'package:zoom_boom/core/config/environment_config.dart';
import 'package:zoom_boom/main.dart' as runner;

/// Development entry point for the Sofina AI application.
/// This file configures the app for development environment.
/// The entry point for the development version of the application.
Future<void> main() async {
  const envConfig = EnvConfig(
    appName: 'ZoomBoom (Dev)',
    flavor: AppFlavors.dev,
    baseUrl: 'https://frfdghbluynkznqzqzki.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImZyZmRnaGJsdXlua3pucXpxemtpIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NDMwNzc0NjMsImV4cCI6MjA1ODY1MzQ2M30.oRoLxP4MkUyu7F_NTIatFgDlIohlZV5oEab0FWXx-lk',
    googleClientId: '116509472610-kv67rlsi1fb1k4te8oejb73jm94ihf82.apps.googleusercontent.com',
    webClientId: '116509472610-03et9clm73ea0ppivoon01ieef2g9bvn.apps.googleusercontent.com',
    appsflyerDevKey: '2cCTMXh4RaFAUGixZKsAEU',
    appsflyerAppId: '6749936210',
  );
  return runner.main([], envConfig);
}
