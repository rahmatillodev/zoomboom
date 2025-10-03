import 'package:zoom_boom/core/config/environment_config.dart';
import 'package:zoom_boom/main.dart' as runner;

/// Production entry point for the Sofina AI application.
/// This file configures the app for production environment.
/// The entry point for the production version of the application.
Future<void> main() async {
  const envConfig = EnvConfig(
    appName: 'ZoomBoom',
    flavor: AppFlavors.prod,
    baseUrl: 'https://emjijcniipcmexesvtnw.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImVtamlqY25paXBjbWV4ZXN2dG53Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NDMwNzAyNDIsImV4cCI6MjA1ODY0NjI0Mn0.05DdUk4hXzdtdsCvJ-DJdIKJK21NNGThx60UM5Z7_JU',
    googleClientId: '417480934177-5odq29ufepjm506kcsuik8a60d20nhhj.apps.googleusercontent.com',
    webClientId: '417480934177-jd1va4s10gitge9rav6fmkgn2bjicn31.apps.googleusercontent.com',
    appsflyerDevKey: '2cCTMXh4RaFAUGixZKsAEU',
    appsflyerAppId: '6749936210',
  );
  return runner.main([], envConfig);
}
