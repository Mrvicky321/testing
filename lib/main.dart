import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:testing/phone_auth/phone_screen.dart';
import 'package:testing/phone_auth/splash_screen.dart';
import 'firebase_options.dart';
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Phone Auth',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const PhoneScreen(),
    );
  }
}
