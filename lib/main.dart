import 'package:flutter/material.dart';
import 'package:press_club/Colors/AppTheme.dart';
import 'package:press_club/Screens/SplashScreen.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  await Supabase.initialize(
      url: 'https://uutlwdqwswhvctvwlbqa.supabase.co',
      anonKey:
          'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InV1dGx3ZHF3c3dodmN0dndsYnFhIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTUxODMxMjgsImV4cCI6MjA3MDc1OTEyOH0.kb06SwkH5_2UrAOm5vKpTwc7NwGmgs9ce30Zvnh4O3s');
  runApp(PressClubApp());
}

class PressClubApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Press Club',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      home: SplashScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
