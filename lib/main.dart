import 'package:flutter/material.dart';
import 'package:untitled3/homepage.dart';
import 'package:device_preview/device_preview.dart';
import 'package:untitled3/splash_screen.dart';

import 'music_manager.dart';

Future<void> main() async {
  //runApp(MyApp());
  runApp(DevicePreview(enabled: false, builder: (context) => MyApp()));
  MusicManager.playBackgroundMusic();
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: SplashScreen());
  }
}
