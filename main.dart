// // // import 'package:flutter/material.dart';
// // // import 'package:shop/Screens/Auth/LoginPage.dart';
// // //
// // // void main() {
// // //   runApp(const ElectroEcomApp());
// // // }
// // //
// // // class ElectroEcomApp extends StatelessWidget {
// // //   const ElectroEcomApp({super.key});
// // //
// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return MaterialApp(
// // //       title: 'Electro Ecom Login',
// // //       debugShowCheckedModeBanner: false,
// // //       theme: ThemeData(
// // //         colorScheme: ColorScheme.fromSeed(
// // //           seedColor: Colors.blueAccent,
// // //           brightness: Brightness.light,
// // //           primary: Colors.blueAccent[700],
// // //           secondary: Colors.amber,
// // //         ),
// // //         // Use a very light grey for the background to make the card pop
// // //         scaffoldBackgroundColor: Colors.grey[50],
// // //         useMaterial3: true,
// // //
// // //         // Clean input field theme
// // //         inputDecorationTheme: InputDecorationTheme(
// // //           border: OutlineInputBorder(
// // //             borderRadius: BorderRadius.circular(12.0),
// // //             // No border when not focused
// // //             borderSide: BorderSide.none,
// // //           ),
// // //           filled: true,
// // //           fillColor: Colors.grey[100],
// // //           contentPadding:
// // //           const EdgeInsets.symmetric(vertical: 16.0, horizontal: 12.0),
// // //         ),
// // //
// // //         // Standard elevated button theme
// // //         elevatedButtonTheme: ElevatedButtonThemeData(
// // //           style: ElevatedButton.styleFrom(
// // //             shape: RoundedRectangleBorder(
// // //               borderRadius: BorderRadius.circular(12.0),
// // //             ),
// // //             padding: const EdgeInsets.symmetric(vertical: 16.0),
// // //             backgroundColor: Colors.blueAccent[700],
// // //             foregroundColor: Colors.white,
// // //             textStyle: const TextStyle(
// // //               fontSize: 16,
// // //               fontWeight: FontWeight.bold,
// // //             ),
// // //           ),
// // //         ),
// // //
// // //         // --- NEW: Theme for TextButtons ---
// // //         textButtonTheme: TextButtonThemeData(
// // //           style: TextButton.styleFrom(
// // //             foregroundColor: Colors.blueAccent[700],
// // //             textStyle: const TextStyle(
// // //               fontWeight: FontWeight.bold,
// // //             ),
// // //           ),
// // //         ),
// // //       ),
// // //       home: const LoginPage(),
// // //     );
// // //   }
// // // }
// // //
// //
// //
// // // lib/main.dart
// //
// // import 'package:flutter/material.dart';
// // import 'package:firebase_core/firebase_core.dart';
// // import 'package:firebase_auth/firebase_auth.dart';
// // import 'package:shop/Screens/Auth/LoginPage.dart';
// // import 'package:shop/Screens/home_screen.dart';
// //
// // void main() async {
// //   WidgetsFlutterBinding.ensureInitialized();
// //   await Firebase.initializeApp(); // Required
// //   runApp(const ElectroEcomApp());
// // }
// //
// // class ElectroEcomApp extends StatelessWidget {
// //   const ElectroEcomApp({super.key});
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return MaterialApp(
// //       title: 'Electro Ecom',
// //       debugShowCheckedModeBanner: false,
// //       theme: ThemeData(
// //         colorScheme: ColorScheme.fromSeed(
// //           seedColor: Colors.blueAccent,
// //           brightness: Brightness.light,
// //           primary: Colors.blueAccent[700],
// //           secondary: Colors.amber,
// //         ),
// //         scaffoldBackgroundColor: Colors.grey[50],
// //         useMaterial3: true,
// //
// //         // Input fields
// //         inputDecorationTheme: InputDecorationTheme(
// //           border: OutlineInputBorder(
// //             borderRadius: BorderRadius.circular(12.0),
// //             borderSide: BorderSide.none,
// //           ),
// //           filled: true,
// //           fillColor: Colors.grey[100],
// //           contentPadding: const EdgeInsets.symmetric(
// //             vertical: 16.0,
// //             horizontal: 12.0,
// //           ),
// //         ),
// //
// //         // Elevated Button
// //         elevatedButtonTheme: ElevatedButtonThemeData(
// //           style: ElevatedButton.styleFrom(
// //             shape: RoundedRectangleBorder(
// //               borderRadius: BorderRadius.circular(12.0),
// //             ),
// //             padding: const EdgeInsets.symmetric(vertical: 16.0),
// //             backgroundColor: Colors.blueAccent[700],
// //             foregroundColor: Colors.white,
// //             textStyle: const TextStyle(
// //               fontSize: 16,
// //               fontWeight: FontWeight.bold,
// //             ),
// //           ),
// //         ),
// //
// //         // TextButton (for "Forgot Password?", "Sign Up")
// //         textButtonTheme: TextButtonThemeData(
// //           style: TextButton.styleFrom(
// //             foregroundColor: Colors.blueAccent[700],
// //             textStyle: const TextStyle(fontWeight: FontWeight.bold),
// //           ),
// //         ),
// //       ),
// //       home: const AuthWrapper(), // Auto-login logic
// //     );
// //   }
// // }
// //
// // // New: Checks if user is already logged in
// // class AuthWrapper extends StatelessWidget {
// //   const AuthWrapper({super.key});
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return StreamBuilder<User?>(
// //       stream: FirebaseAuth.instance.authStateChanges(),
// //       builder: (context, snapshot) {
// //         // Show loading while checking auth state
// //         if (snapshot.connectionState == ConnectionState.waiting) {
// //           return const Scaffold(
// //             body: Center(
// //               child: CircularProgressIndicator(
// //                 color: Colors.blueAccent,
// //               ),
// //             ),
// //           );
// //         }
// //
// //         // User is logged in → go to Home
// //         if (snapshot.hasData) {
// //           return const HomeScreen();
// //         }
// //
// //         // Not logged in → show Login
// //         return const LoginPage();
// //       },
// //     );
// //   }
// // }
//
// // lib/main.dart
// import 'package:flutter/material.dart';
// import 'package:firebase_core/firebase_core.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:shop/Screens/Auth/LoginPage.dart';
// import 'package:shop/Screens/home_screen.dart';
//
// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   await Firebase.initializeApp(); // <-- Firebase init
//   runApp(const ElectroEcomApp());
// }
//
// class ElectroEcomApp extends StatelessWidget {
//   const ElectroEcomApp({super.key});
//
//   // ──────────────────────────────────────────────────────────────
//   //  Theme – Material 3, blue‑accent‑like primary colour
//   // ──────────────────────────────────────────────────────────────
//   @override
//   Widget build(BuildContext context) {
//     const primaryBlue = Color(0xFF1976D2); // same as old blueAccent[700]
//
//     return MaterialApp(
//       title: 'Electro Ecom',
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData(
//         useMaterial3: true,
//         colorScheme: ColorScheme.fromSeed(
//           seedColor: primaryBlue,
//           brightness: Brightness.light,
//           primary: primaryBlue,
//           secondary: Colors.amber,
//         ),
//         scaffoldBackgroundColor: Colors.grey[50],
//
//         // ── Input fields ───────────────────────────────────────
//         inputDecorationTheme: InputDecorationTheme(
//           border: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(12),
//             borderSide: BorderSide.none,
//           ),
//           filled: true,
//           fillColor: Colors.grey[100],
//           contentPadding: const EdgeInsets.symmetric(
//             vertical: 16,
//             horizontal: 12,
//           ),
//         ),
//
//         // ── Elevated buttons ───────────────────────────────────
//         elevatedButtonTheme: ElevatedButtonThemeData(
//           style: ElevatedButton.styleFrom(
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(12),
//             ),
//             padding: const EdgeInsets.symmetric(vertical: 16),
//             backgroundColor: primaryBlue,
//             foregroundColor: Colors.white,
//             textStyle: const TextStyle(
//               fontSize: 16,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//         ),
//
//         // ── Text buttons (Forgot / Sign‑up) ───────────────────
//         textButtonTheme: TextButtonThemeData(
//           style: TextButton.styleFrom(
//             foregroundColor: primaryBlue,
//             textStyle: const TextStyle(fontWeight: FontWeight.bold),
//           ),
//         ),
//       ),
//       home: const AuthWrapper(),
//     );
//   }
// }
//
// // ──────────────────────────────────────────────────────────────
// //  AuthWrapper – shows splash while checking auth state
// // ──────────────────────────────────────────────────────────────
// class AuthWrapper extends StatelessWidget {
//   const AuthWrapper({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return StreamBuilder<User?>(
//       stream: FirebaseAuth.instance.authStateChanges(),
//       builder: (context, snapshot) {
//         // ── Still checking auth ───────────────────────────────
//         if (snapshot.connectionState == ConnectionState.waiting) {
//           return const _SplashScreen();
//         }
//
//         // ── User logged in → Home ─────────────────────────────
//         if (snapshot.hasData) {
//           return const HomeScreen();
//         }
//
//         // ── Not logged in → Login ─────────────────────────────
//         return const LoginPage();
//       },
//     );
//   }
// }
//
// // ──────────────────────────────────────────────────────────────
// //  Simple splash with your logo (optional – you can delete if you
// //  only want the native splash from flutter_native_splash)
// // ──────────────────────────────────────────────────────────────
// class _SplashScreen extends StatelessWidget {
//   const _SplashScreen();
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF5F7FA),
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             // Uncomment if you want the PNG logo here
//             // Image.asset('assets/logo/Shoplon.png', width: 120),
//             const SizedBox(height: 24),
//             const CircularProgressIndicator(
//               color: Color(0xFF1976D2),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// lib/main.dart

import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart' as firebase_auth; // ALIAS
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:shop/Screens/Auth/LoginPage.dart';
import 'package:shop/Screens/home_screen.dart';
import 'package:shop/Screens/admin_main.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // === INITIALIZE SUPABASE ===
  await Supabase.initialize(
    url: 'https://wpirjusdhdqrszunmuld.supabase.co',        // Replace with your Supabase URL
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6IndwaXJqdXNkaGRxcnN6dW5tdWxkIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjI2Njg2OTksImV4cCI6MjA3ODI0NDY5OX0.QH_jEXkxQ9Yl8mEvTLy30zDXOWm4t4ptfEIFtoEFY-M',        // Replace with your anon key
  );

  // === INITIALIZE FIREBASE ===
  await Firebase.initializeApp();

  runApp(const ElectroEcomApp());
}

class ElectroEcomApp extends StatelessWidget {
  const ElectroEcomApp({super.key});

  @override
  Widget build(BuildContext context) {
    const primaryBlue = Color(0xFF1976D2);

    return MaterialApp(
      title: 'Electro Ecom',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: primaryBlue,
          brightness: Brightness.light,
          primary: primaryBlue,
          secondary: Colors.amber,
        ),
        scaffoldBackgroundColor: Colors.grey[50],
        inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          filled: true,
          fillColor: Colors.grey[100],
          contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            padding: const EdgeInsets.symmetric(vertical: 16),
            backgroundColor: primaryBlue,
            foregroundColor: Colors.white,
            textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ),
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            foregroundColor: primaryBlue,
            textStyle: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
      ),

      // === NAMED ROUTES ===
      routes: {
        '/login': (context) => const LoginPage(),
        '/home': (context) => const HomeScreen(),
        '/admin': (context) => const AdminMain(),
      },

      initialRoute: '/',
      home: const AuthWrapper(),
    );
  }
}

// ──────────────────────────────────────────────────────────────
//  AuthWrapper – Checks if user is admin
// ──────────────────────────────────────────────────────────────
class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  Future<Widget> _getLandingPage(firebase_auth.User user) async {
    try {
      final doc = await FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .get();

      final bool isAdmin = doc.exists && (doc.data()?['isAdmin'] as bool? ?? false);
      return isAdmin ? const AdminMain() : const HomeScreen();
    } catch (e) {
      return const HomeScreen(); // Fallback
    }
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<firebase_auth.User?>(
      stream: firebase_auth.FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        // Still checking auth
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const _SplashScreen();
        }

        // User is logged in
        if (snapshot.hasData) {
          final user = snapshot.data!;
          return FutureBuilder<Widget>(
            future: _getLandingPage(user),
            builder: (context, pageSnapshot) {
              if (pageSnapshot.connectionState == ConnectionState.waiting) {
                return const _SplashScreen();
              }
              return pageSnapshot.data ?? const HomeScreen();
            },
          );
        }

        // Not logged in → Login
        return const LoginPage();
      },
    );
  }
}

// ──────────────────────────────────────────────────────────────
//  Splash Screen
// ──────────────────────────────────────────────────────────────
class _SplashScreen extends StatelessWidget {
  const _SplashScreen();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Uncomment to show logo
            // Image.asset('assets/logo/Shoplon.png', width: 120),
            const SizedBox(height: 24),
            const CircularProgressIndicator(color: Color(0xFF1976D2)),
          ],
        ),
      ),
    );
  }
}