import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import 'firebase_options.dart';

// 🔹 Bindings (YOUR RESPONSIBILITY)
import 'package:thriftly/data/bindings/auth/login_binding.dart';
import 'package:thriftly/data/bindings/auth/reset_password_binding.dart';
import 'package:thriftly/data/bindings/auth/signup_binding.dart';
import 'package:thriftly/data/bindings/product_binding.dart';

// 🔹 Screens
import 'screens/splash_screen.dart';
import 'screens/intro/intro_slider.dart';
import 'screens/auth/login_screen.dart';
import 'screens/auth/signup_screen.dart';
import 'screens/auth/forgot_password_screen.dart';
import 'screens/auth/accountcreatedsucessscreen.dart';
import 'screens/auth/otp_screen.dart';
import 'screens/auth/newpasswordscreen.dart';

import 'screens/home/home_screen.dart';
import 'screens/home/search_screen.dart';
import 'screens/home/mobiles_screen.dart';
import 'screens/home/vehicles_screen.dart';
import 'screens/home/bikes_screen.dart';
import 'screens/home/property_screen.dart';
import 'screens/home/furniture_screen.dart';
import 'screens/home/clothes_screen.dart';
import 'screens/home/product_form.dart';

Future<void> main() async {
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
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Thriftly',

      // 🔹 THEME (BASIC – NOT YOUR CORE TASK)
      theme: ThemeData(
        primaryColor: const Color(0xFF8364E8),
        scaffoldBackgroundColor: Colors.white,
        textTheme: GoogleFonts.poppinsTextTheme(
          Theme.of(context).textTheme,
        ),
      ),

      // 🔹 IMPORTANT: NEVER USE '/' AS INITIAL ROUTE
      initialRoute: '/splash',

      // 🔹 GETX ROUTES + BINDINGS
      getPages: [
        // Splash
        GetPage(
          name: '/splash',
          page: () => const SplashScreen(),
        ),

        // Intro
        GetPage(
          name: '/intro',
          page: () => const IntroSlider(),
        ),

        // 🔐 AUTH FLOW (YOUR CORE WORK)
        GetPage(
          name: '/login',
          page: () => const LoginScreen(),
          binding: LoginBinding(),
        ),
        GetPage(
          name: '/signup',
          page: () => SignUpScreen(),
          binding: SignUpBinding(),
        ),
        GetPage(
          name: '/forgot',
          page: () => const ForgotPasswordScreen(),
          binding: ResetPasswordBinding(),
        ),
        GetPage(
          name: '/otp',
          page: () => const OTPScreen(),
        ),
        GetPage(
          name: '/newPassword',
          page: () => const NewPasswordScreen(),
        ),
        GetPage(
          name: '/accountSuccess',
          page: () => const AccountCreatedSuccessScreen(),
        ),

        // 🏠 HOME + PRODUCTS (YOUR CORE WORK)
        GetPage(
          name: '/home',
          page: () => const HomeScreen(),
          binding: ProductBinding(),
        ),

        // Search
        GetPage(
          name: '/search',
          page: () => const SearchScreen(),
        ),

        // Categories (USING SAME PRODUCT BINDING)
        GetPage(
          name: '/mobiles',
          page: () => const MobilesScreen(),
          binding: ProductBinding(),
        ),
        GetPage(
          name: '/vehicles',
          page: () => const VehiclesScreen(),
          binding: ProductBinding(),
        ),
        GetPage(
          name: '/bikes',
          page: () => const BikesScreen(),
          binding: ProductBinding(),
        ),
        GetPage(
          name: '/property',
          page: () => const PropertyScreen(),
          binding: ProductBinding(),
        ),
        GetPage(
          name: '/furniture',
          page: () => const FurnitureScreen(),
          binding: ProductBinding(),
        ),
        GetPage(
          name: '/clothes',
          page: () => const ClothesScreen(),
          binding: ProductBinding(),
        ),

        // Add Product
        GetPage(
          name: '/productForm',
          page: () => const ProductFormScreen(),
          binding: ProductBinding(),
        ),
      ],
    );
  }
}
