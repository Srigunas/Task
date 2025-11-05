import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'Listing_Screen/listing_screen.dart';
import 'Listing_Screen/listing_controller.dart';
import 'Login/login_controller.dart';
import 'Login/login_screen.dart';
import 'Login/otp_screen.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => LoginController()),
        ChangeNotifierProvider(create: (_) => ListingController()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Static Login Demo',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.indigo,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const LoginScreen(),
        '/otp': (context) => const OtpScreen(),
        '/home': (context) => const ListingScreen(),
      },
    );
  }
}
