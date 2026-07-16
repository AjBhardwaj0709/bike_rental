import 'package:bike_rental/providers/auth_provider.dart';
import 'package:bike_rental/providers/product_provider.dart';
import 'package:bike_rental/providers/search_provider.dart';
import 'package:bike_rental/screens/auth/login_screen.dart';
import 'package:bike_rental/screens/auth/otp_screen.dart';
import 'package:bike_rental/screens/details/product_details_screen.dart';
import 'package:bike_rental/screens/home/home_screen.dart';
import 'package:bike_rental/screens/splash/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => ProductProvider()),
        ChangeNotifierProvider(create: (_) => SearchProvider()),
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
      title: 'Bike Rental',

      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),

      initialRoute: '/',

      routes: {
        '/': (context) => const SplashScreen(),
        '/login': (context) => const LoginScreen(),
        '/otp': (context) => const OtpScreen(),
        '/home': (context) => const HomeScreen(),
        // '/details': (context) => const ProductDetailsScreen(),
      },
    );
  }
}
