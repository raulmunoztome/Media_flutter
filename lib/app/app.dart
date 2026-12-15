
import 'package:flutter/material.dart';
import 'package:media_tracker/app/config/app_theme.dart';
import 'package:media_tracker/ui/pages/home_page.dart';

class MediaTrackerApp extends StatelessWidget {
  const MediaTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MediaTracker',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: const HomePage(),
    );
  }
}
