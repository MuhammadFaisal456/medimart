// // import 'package:flutter/material.dart';
// // import 'package:shared_preferences/shared_preferences.dart';
// // import 'package:medimart/views/auth/signup.dart';
// // import 'package:medimart/tab_controller/tabbar.dart';
// //
// // class SplashScreen extends StatefulWidget {
// //   const SplashScreen({super.key});
// //
// //   @override
// //   State<SplashScreen> createState() => _SplashScreenState();
// // }
// //
// // class _SplashScreenState extends State<SplashScreen>
// //     with SingleTickerProviderStateMixin {
// //   late AnimationController _controller;
// //   late Animation<double> _fadeAnimation;
// //
// //   @override
// //   void initState() {
// //     super.initState();
// //
// //     // Fade-in animation
// //     _controller = AnimationController(
// //       vsync: this,
// //       duration: const Duration(milliseconds: 1000),
// //     );
// //
// //     _fadeAnimation = CurvedAnimation(
// //       parent: _controller,
// //       curve: Curves.easeIn,
// //     );
// //
// //     _controller.forward();
// //
// //     // Navigate after 2.5 seconds based on profile completion
// //     _navigateNext();
// //   }
// //
// //   Future<void> _navigateNext() async {
// //     await Future.delayed(const Duration(seconds: 2));
// //
// //     SharedPreferences prefs = await SharedPreferences.getInstance();
// //     bool isProfileComplete = prefs.getBool('isProfileComplete') ?? false;
// //
// //     if (!mounted) return;
// //
// //     if (isProfileComplete) {
// //       Navigator.pushReplacement(
// //         context,
// //         MaterialPageRoute(builder: (_) => const TabBarScreen()),
// //       );
// //     } else {
// //       Navigator.pushReplacement(
// //         context,
// //         MaterialPageRoute(builder: (_) => const SignUpScreen()),
// //       );
// //     }
// //   }
// //
// //   @override
// //   void dispose() {
// //     _controller.dispose();
// //     super.dispose();
// //   }
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       backgroundColor: Colors.white,
// //       body: FadeTransition(
// //         opacity: _fadeAnimation,
// //         child: Center(
// //           child: Column(
// //             mainAxisSize: MainAxisSize.min,
// //             children: const [
// //               Icon(Icons.medical_services, size: 64, color: Colors.blue),
// //               SizedBox(height: 12),
// //               Text(
// //                 'MediMart',
// //                 style: TextStyle(
// //                   fontSize: 28,
// //                   fontWeight: FontWeight.bold,
// //                   color: Colors.blue,
// //                 ),
// //               ),
// //             ],
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }
//
// // splash.dart
// // //
// // import 'package:flutter/material.dart';
// // import 'package:shared_preferences/shared_preferences.dart';
// // import 'package:medimart/views/auth/signup.dart';
// // import 'package:medimart/views/tab_controller/tabbar.dart'; // ✅ Updated import
// //
// // class SplashScreen extends StatefulWidget {
// //   const SplashScreen({super.key});
// //
// //   @override
// //   State<SplashScreen> createState() => _SplashScreenState();
// // }
// //
// // class _SplashScreenState extends State<SplashScreen>
// //     with SingleTickerProviderStateMixin {
// //   late AnimationController _controller;
// //   late Animation<double> _fadeAnimation;
// //
// //   @override
// //   void initState() {
// //     super.initState();
// //
// //     // Fade-in animation
// //     _controller = AnimationController(
// //       vsync: this,
// //       duration: const Duration(milliseconds: 1000),
// //     );
// //
// //     _fadeAnimation = CurvedAnimation(
// //       parent: _controller,
// //       curve: Curves.easeIn,
// //     );
// //
// //     _controller.forward();
// //
// //     // Navigate after 2 seconds based on profile completion
// //     _navigateNext();
// //   }
// //
// //   Future<void> _navigateNext() async {
// //     await Future.delayed(const Duration(seconds: 2));
// //
// //     // ✅ If profile is complete, go to Home
// //     SharedPreferences prefs = await SharedPreferences.getInstance();
// //     bool isProfileComplete = prefs.getBool('isProfileComplete') ?? false;
// //
// //     if (!mounted) return;
// //
// //     if (isProfileComplete) {
// //       Navigator.pushReplacement(
// //         context,
// //         MaterialPageRoute(builder: (_) => const TabBarScreen()), // ✅ Updated navigation
// //       );
// //     } else {
// //       Navigator.pushReplacement(
// //         context,
// //         MaterialPageRoute(builder: (_) => const SignUpScreen()),
// //       );
// //     }
// //   }
// //
// //   @override
// //   void dispose() {
// //     _controller.dispose();
// //     super.dispose();
// //   }
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       backgroundColor: Colors.white,
// //       body: FadeTransition(
// //         opacity: _fadeAnimation,
// //         child: Center(
// //           child: Column(
// //             mainAxisSize: MainAxisSize.min,
// //             children: const [
// //               Icon(Icons.medical_services, size: 64, color: Colors.blue),
// //               SizedBox(height: 12),
// //               Text(
// //                 'MediMart',
// //                 style: TextStyle(
// //                   fontSize: 28,
// //                   fontWeight: FontWeight.bold,
// //                   color: Colors.blue,
// //                 ),
// //               ),
// //             ],
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }
//
//
// // import 'package:flutter/material.dart';
// // import '../home.dart';
// //
// // class SplashScreen extends StatelessWidget {
// //   const SplashScreen({super.key});
// //   void navigateToHome(BuildContext context) {
// //     if (!context.mounted) return;
// //     Navigator.pushReplacement(
// //       context,
// //       MaterialPageRoute(builder: (_) => const HomeScreen()),
// //     );
// //   }
// //
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       body: Center(
// //         child: ElevatedButton(
// //           onPressed: () => navigateToHome(context),
// //           child: Text('Go to Home'),
// //         ),
// //       ),
// //     );
// //   }
// // }
//
//
//
//
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import '../home.dart';
//
// class SplashScreen extends StatelessWidget {
//   const SplashScreen({super.key});
//
//   void navigateToHome(BuildContext context) {
//     if (!context.mounted) return;
//     Navigator.pushReplacement(
//       context,
//       MaterialPageRoute(builder: (_) => const HomeScreen()),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     // Enable edge-to-edge display for this screen
//     SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
//
//     return Scaffold(
//       extendBodyBehindAppBar: true, // Ensures background goes under system bars
//       body: Stack(
//         fit: StackFit.expand, // Covers full screen (no black bars)
//         children: [
//           // Background
//           Container(
//             decoration: const BoxDecoration(
//               gradient: LinearGradient(
//                 colors: [Colors.deepPurple, Colors.black],
//                 begin: Alignment.topCenter,
//                 end: Alignment.bottomCenter,
//               ),
//             ),
//           ),
//
//           // Foreground content
//           Center(
//             child: ElevatedButton(
//               onPressed: () => navigateToHome(context),
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: Colors.white,
//                 foregroundColor: Colors.deepPurple,
//               ),
//               child: const Text('Go to Home'),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }



import 'package:flutter/material.dart';
import 'package:medimart/views/signup.dart'; // for SignUpScreen

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();

    // Fade-in animation
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeIn,
    );

    _controller.forward();

    // Navigate to SignUpScreen after 2.5 seconds
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const SignUpScreen()),
        );
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // Gradient text shader
  Shader get _textGradient => const LinearGradient(
    colors: [Color(0xFF6A1B9A), Color(0xFF8E24AA)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  ).createShader(const Rect.fromLTWH(0, 0, 200, 70));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF4A148C), Color(0xFF7B1FA2)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // App icon
                Icon(
                  Icons.local_mall_rounded,
                  size: 80,
                  color: Colors.white.withOpacity(0.9),
                ),
                const SizedBox(height: 20),

                // Gradient title
                Text(
                  "MediMart",
                  style: TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                    foreground: Paint()..shader = _textGradient,
                    letterSpacing: 1.5,
                  ),
                ),
                const SizedBox(height: 8),

                // Tagline
                const Text(
                  "Your Health, Our Priority",
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.white70,
                    letterSpacing: 0.5,
                  ),
                ),
                const SizedBox(height: 30),

                // Loading spinner
                const CircularProgressIndicator(
                  color: Colors.white70,
                  strokeWidth: 2.5,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
