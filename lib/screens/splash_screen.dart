// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
//
// class SplashScreen extends StatefulWidget {
//   const SplashScreen({super.key});
//
//   @override
//   State<SplashScreen> createState() => _SplashScreenState();
// }
//
// class _SplashScreenState extends State<SplashScreen> {
//   @override
//   void initState() {
//     super.initState();
//
//     // Auto navigate to intro slider after 3 seconds
//     Future.delayed(const Duration(seconds: 3), () {
//       Navigator.pushReplacementNamed(context, '/intro');
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final height = MediaQuery.of(context).size.height;
//
//     return Scaffold(
//       backgroundColor: const Color(0xFF8364E8), // Lavender background
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//
//             // App Name
//             Text(
//               "Thriftly",
//               style: GoogleFonts.poppins(
//                 fontSize: height * 0.06, // responsive size
//                 fontWeight: FontWeight.bold,
//                 color: Colors.white,
//               ),
//             ),
//
//             const SizedBox(height: 12),
//
//             // Subtitle
//             Text(
//               "Preloved Finds Near You",
//               style: GoogleFonts.poppins(
//                 fontSize: height * 0.022,
//                 color: Colors.white70,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();
    _goNext();
  }

  void _goNext() async {
    await Future.delayed(const Duration(seconds: 3));

    if (!mounted) return;

    // ✅ USE GETX NAVIGATION
    Get.offAllNamed('/intro');
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: const Color(0xFF8364E8),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Thriftly",
              style: GoogleFonts.poppins(
                fontSize: height * 0.06,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              "Preloved Finds Near You",
              style: GoogleFonts.poppins(
                fontSize: height * 0.022,
                color: Colors.white70,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
