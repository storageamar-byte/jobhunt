import 'package:flutter/material.dart';
import 'package:sapat/2fa.dart';
import 'package:sapat/address_page.dart';
import 'package:sapat/basic_info_page.dart';
import 'package:sapat/chat_page.dart';
import 'package:sapat/face_recognition.dart';
import 'package:sapat/home_page.dart';
import 'package:sapat/ktp_verification.dart';
import 'package:sapat/login.dart';
import 'package:sapat/notification.dart';
import 'package:sapat/phone_verification.dart';
import 'package:sapat/profile_page.dart';
import 'package:sapat/register_page.dart';
import 'package:sapat/splash_screen.dart';

void main() => runApp(const StaticApp());

class StaticApp extends StatelessWidget {
  const StaticApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Static App',
        theme: ThemeData(
          primarySwatch: Colors.blue,
        ),
        initialRoute: '/splash',
        routes: {
          '/login': (context) => LoginPage(),
          '/register': (context) => RegisterPage(),
          '/home': (context) => HomePage(),
          '/chat': (context) => ChatPage(),
          '/splash': (context) => SplashScreen(),
          '/basic_info': (context) => BasicInfoPage(),
          '/2FA': (context) => Page2FA(),
          '/phone_verification': (context) => PhoneVerificationPage(),
          '/profile': (context) => ProfilePage(),
          '/address': (context) => AddressPage(),
          '/ktp': (context) => KtpVerificationPage(),
          '/face_recognition': (context) => FaceRecognition(),
          '/notification': (context) => NotificationPage(),
        });
  }
}
