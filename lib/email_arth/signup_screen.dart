// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:firebase_core/firebase_core.dart';
// import 'package:flutter/material.dart';
//
// class SignupScreen extends StatefulWidget {
//   const SignupScreen({super.key});
//
//   @override
//   State<SignupScreen> createState() => _SignupScreenState();
// }
//
// class _SignupScreenState extends State<SignupScreen> {
//
//   TextEditingController emailController= TextEditingController();
//   TextEditingController passwordController= TextEditingController();
//   FirebaseAuth _auth =FirebaseAuth.instance;
//
//   Future<void> signup() async{
//     try{
//       await _auth.createUserWithEmailAndPassword
//         (email: emailController.text, password: passwordController.text);
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("Signup Successful")),
//       );
//       Navigator.pop(context);
//     }catch (e){
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("signup is Error $e")),
//       );
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(body: ,);
//   }
// }
