// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:firebase_core/firebase_core.dart';
// import 'views/splash/splash_screen.dart';
//
// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   await Firebase.initializeApp();
//   runApp(const ProviderScope(child: MediMartApp()));
// }
//
// class MediMartApp extends StatelessWidget {
//   const MediMartApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'MediMart',
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData(
//         primarySwatch: Colors.deepPurple,
//       ),
//       home: SplashScreen(), // Splash is first screen
//     );
//   }
// }



  // await Firebase.initializeApp(); // 🔑 Must initialize Firebase


// import 'package:flutter/material.dart';
// import 'package:firebase_core/firebase_core.dart';
// import 'package:medimart/views/splash.dart';
//
// void main() {
//   WidgetsFlutterBinding.ensureInitialized();
//   runApp(const MyApp());
// }
//
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return FutureBuilder(
//       future: Firebase.initializeApp(),
//       builder: (context, snapshot) {
//         if (snapshot.connectionState == ConnectionState.done) {
//           return MaterialApp(
//             title: 'Medimart',
//             debugShowCheckedModeBanner: false,
//             home: SplashScreen(),
//           );
//         }
//
//         if (snapshot.hasError) {
//           return MaterialApp(
//             home: Scaffold(
//               body: Center(child: Text('Firebase init error: ${snapshot.error}')),
//             ),
//           );
//         }
//
//         // While waiting for initialization
//         return MaterialApp(
//           home: Scaffold(
//             body: Center(child: CircularProgressIndicator()),
//           ),
//         );
//       },
//     );
//   }
// }



import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart'; // ✅ ADD THIS LINE
import 'package:medimart/views/splash.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform, // ✅ USE CONFIG
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Medimart',
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
    );
  }
}
