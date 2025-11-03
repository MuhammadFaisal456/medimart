// import 'package:flutter/material.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:medimart/views/home.dart';
//
// class SignUpScreen extends StatefulWidget {
//   const SignUpScreen({super.key});
//
//   @override
//   State<SignUpScreen> createState() => _SignUpScreenState();
// }
//
// class _SignUpScreenState extends State<SignUpScreen> {
//   final _formKey = GlobalKey<FormState>();
//   final _auth = FirebaseAuth.instance;
//   final _firestore = FirebaseFirestore.instance;
//
//   final _emailController = TextEditingController();
//   final _passwordController = TextEditingController();
//   final _nameController = TextEditingController();
//   final FocusNode _nameFocusNode = FocusNode();
//
//   bool _isLoading = false;
//   bool _obscurePassword = true;
//
//   @override
//   void initState() {
//     super.initState();
//     // Automatically focus the name field when the screen opens
//     Future.delayed(const Duration(milliseconds: 400), () {
//       FocusScope.of(context).requestFocus(_nameFocusNode);
//     });
//   }
//
//   Future<void> _signUp() async {
//     if (!_formKey.currentState!.validate()) return;
//
//     setState(() => _isLoading = true);
//     print('🟢 Starting signup process...'); // Debug print
//
//     try {
//       // Step 1: Create Firebase user
//       print('Creating Firebase user...');
//       UserCredential userCredential = await _auth.createUserWithEmailAndPassword(
//         email: _emailController.text.trim(),
//         password: _passwordController.text.trim(),
//       );
//       print('✅ Firebase user created: ${userCredential.user?.uid}');
//
//       final uid = userCredential.user!.uid;
//
//       // Step 2: Save profile data to Firestore
//       print('Saving user data to Firestore...');
//       await _firestore.collection('users').doc(uid).set({
//         'uid': uid,
//         'name': _nameController.text.trim(),
//         'email': _emailController.text.trim(),
//         'role': 'Customer', // default role
//         'createdAt': FieldValue.serverTimestamp(),
//       });
//       print('✅ User data saved to Firestore.');
//
//       // Step 3: Save locally
//       SharedPreferences prefs = await SharedPreferences.getInstance();
//       await prefs.setBool('isProfileComplete', true);
//       await prefs.setString('userRole', 'Customer');
//       print('✅ Saved user info locally in SharedPreferences.');
//
//       // Step 4: Navigate to Home
//       if (!mounted) return;
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('Account created successfully!')),
//       );
//       print('🎉 Signup completed successfully. Navigating to HomeScreen...');
//
//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(builder: (_) => const HomeScreen()),
//       );
//     } on FirebaseAuthException catch (e) {
//       print('❌ FirebaseAuthException: ${e.code} → ${e.message}');
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Signup failed: ${e.message}')),
//       );
//     } on FirebaseException catch (e) {
//       print('🔥 FirebaseException: ${e.code} → ${e.message}');
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Database error: ${e.message}')),
//       );
//     } catch (e, stack) {
//       print('⚠️ Unexpected error during signup: $e');
//       print(stack);
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Unexpected error: $e')),
//       );
//     } finally {
//       if (mounted) setState(() => _isLoading = false);
//       print('🔵 Signup process completed.');
//     }
//   }
//
//   @override
//   void dispose() {
//     _emailController.dispose();
//     _passwordController.dispose();
//     _nameController.dispose();
//     _nameFocusNode.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final themeColor = Theme.of(context).primaryColor;
//
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Sign Up'),
//         centerTitle: true,
//         backgroundColor: themeColor,
//       ),
//       body: GestureDetector(
//         onTap: () => FocusScope.of(context).unfocus(), // dismiss keyboard
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.all(20),
//           child: Form(
//             key: _formKey,
//             child: Column(
//               children: [
//                 const SizedBox(height: 30),
//                 const Icon(Icons.person_add_alt_1_rounded,
//                     size: 90, color: Colors.blue),
//                 const SizedBox(height: 20),
//
//                 // --- Full Name ---
//                 TextFormField(
//                   focusNode: _nameFocusNode,
//                   controller: _nameController,
//                   textInputAction: TextInputAction.next,
//                   keyboardType: TextInputType.name,
//                   decoration: InputDecoration(
//                     labelText: 'Full Name',
//                     prefixIcon: const Icon(Icons.person_outline),
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                   ),
//                   validator: (value) =>
//                   value == null || value.isEmpty ? 'Enter your name' : null,
//                 ),
//                 const SizedBox(height: 12),
//
//                 // --- Email ---
//                 TextFormField(
//                   controller: _emailController,
//                   textInputAction: TextInputAction.next,
//                   keyboardType: TextInputType.emailAddress,
//                   decoration: InputDecoration(
//                     labelText: 'Email',
//                     prefixIcon: const Icon(Icons.email_outlined),
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                   ),
//                   validator: (value) => value != null && value.contains('@')
//                       ? null
//                       : 'Enter a valid email',
//                 ),
//                 const SizedBox(height: 12),
//
//                 // --- Password ---
//                 TextFormField(
//                   controller: _passwordController,
//                   obscureText: _obscurePassword,
//                   decoration: InputDecoration(
//                     labelText: 'Password',
//                     prefixIcon: const Icon(Icons.lock_outline),
//                     suffixIcon: IconButton(
//                       icon: Icon(_obscurePassword
//                           ? Icons.visibility_off
//                           : Icons.visibility),
//                       onPressed: () =>
//                           setState(() => _obscurePassword = !_obscurePassword),
//                     ),
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                   ),
//                   validator: (value) => value != null && value.length >= 6
//                       ? null
//                       : 'Password must be at least 6 characters',
//                 ),
//                 const SizedBox(height: 30),
//
//                 // --- Create Account Button ---
//                 _isLoading
//                     ? const CircularProgressIndicator()
//                     : ElevatedButton.icon(
//                   icon: const Icon(Icons.check_circle_outline),
//                   label: const Text('Create Account',
//                       style: TextStyle(fontSize: 18)),
//                   onPressed: _signUp,
//                   style: ElevatedButton.styleFrom(
//                     minimumSize: const Size(double.infinity, 50),
//                     backgroundColor: themeColor,
//                     foregroundColor: Colors.white,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                   ),
//                 ),
//
//                 const SizedBox(height: 20),
//
//                 // --- Back to Login ---
//                 TextButton(
//                   onPressed: () {
//                     Navigator.pop(context);
//                   },
//                   child: const Text(
//                     'Already have an account? Log in',
//                     style: TextStyle(color: Colors.blue),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
//

// with navigation to home screen in case of sucessful login/signup

import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:medimart/views/home.dart';
import 'package:medimart/views/home.dart'; // optional if you have login screen

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _formKey = GlobalKey<FormState>();
  final _auth = FirebaseAuth.instance;
  final _firestore = FirebaseFirestore.instance;

  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _nameController = TextEditingController();
  final FocusNode _nameFocusNode = FocusNode();

  bool _isLoading = false;
  bool _obscurePassword = true;

  @override
  void initState() {
    super.initState();

    // If user is already signed in, go directly to Home
    final user = _auth.currentUser;
    if (user != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const HomeScreen()),
        );
      });
    }

    // Automatically focus the name field when screen opens
    Future.delayed(const Duration(milliseconds: 400), () {
      FocusScope.of(context).requestFocus(_nameFocusNode);
    });
  }

  Future<void> _signUp() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);
    print('🟢 Starting signup process...');

    try {
      // Step 1: Create Firebase user
      print('Creating Firebase user...');
      UserCredential userCredential = await _auth.createUserWithEmailAndPassword(
        email: _emailController.text.trim(),
        password: _passwordController.text.trim(),
      );
      final uid = userCredential.user!.uid;
      print('✅ Firebase user created: $uid');

      // Step 2: Save profile data to Firestore
      print('Saving user data to Firestore...');
      await _firestore.collection('users').doc(uid).set({
        'uid': uid,
        'name': _nameController.text.trim(),
        'email': _emailController.text.trim(),
        'role': 'Customer',
        'createdAt': FieldValue.serverTimestamp(),
      });
      print('✅ User data saved to Firestore.');

      // Step 3: Save locally
      SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setBool('isProfileComplete', true);
      await prefs.setString('userRole', 'Customer');
      print('✅ Saved user info locally.');

      // Step 4: Navigate to Home after signup
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Account created successfully!')),
      );

      print('🎉 Navigating to HomeScreen...');
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => const HomeScreen()),
            (route) => false, // remove all previous routes
      );
    } on FirebaseAuthException catch (e) {
      print('❌ FirebaseAuthException: ${e.code} → ${e.message}');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Signup failed: ${e.message}')),
      );
    } on FirebaseException catch (e) {
      print('🔥 FirebaseException: ${e.code} → ${e.message}');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Database error: ${e.message}')),
      );
    } catch (e, stack) {
      print('⚠️ Unexpected error during signup: $e');
      print(stack);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Unexpected error: $e')),
      );
    } finally {
      if (mounted) setState(() => _isLoading = false);
      print('🔵 Signup process completed.');
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _nameController.dispose();
    _nameFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final themeColor = Theme.of(context).primaryColor;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Sign Up'),
        centerTitle: true,
        backgroundColor: themeColor,
      ),
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                const SizedBox(height: 30),
                const Icon(Icons.person_add_alt_1_rounded, size: 90, color: Colors.blue),
                const SizedBox(height: 20),

                // Full Name
                TextFormField(
                  focusNode: _nameFocusNode,
                  controller: _nameController,
                  textInputAction: TextInputAction.next,
                  keyboardType: TextInputType.name,
                  decoration: InputDecoration(
                    labelText: 'Full Name',
                    prefixIcon: const Icon(Icons.person_outline),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  validator: (value) => value == null || value.isEmpty ? 'Enter your name' : null,
                ),
                const SizedBox(height: 12),

                // Email
                TextFormField(
                  controller: _emailController,
                  textInputAction: TextInputAction.next,
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    labelText: 'Email',
                    prefixIcon: const Icon(Icons.email_outlined),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  validator: (value) =>
                  value != null && value.contains('@') ? null : 'Enter a valid email',
                ),
                const SizedBox(height: 12),

                // Password
                TextFormField(
                  controller: _passwordController,
                  obscureText: _obscurePassword,
                  decoration: InputDecoration(
                    labelText: 'Password',
                    prefixIcon: const Icon(Icons.lock_outline),
                    suffixIcon: IconButton(
                      icon: Icon(_obscurePassword ? Icons.visibility_off : Icons.visibility),
                      onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
                    ),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  validator: (value) =>
                  value != null && value.length >= 6 ? null : 'Password must be at least 6 characters',
                ),
                const SizedBox(height: 30),

                // Signup Button
                _isLoading
                    ? const CircularProgressIndicator()
                    : ElevatedButton.icon(
                  icon: const Icon(Icons.check_circle_outline),
                  label: const Text('Create Account', style: TextStyle(fontSize: 18)),
                  onPressed: _signUp,
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(double.infinity, 50),
                    backgroundColor: themeColor,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                ),

                const SizedBox(height: 20),

                // Back to Login
                TextButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => const HomeScreen()),
                    );
                  },
                  child: const Text('Already have an account? Log in', style: TextStyle(color: Colors.blue)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
