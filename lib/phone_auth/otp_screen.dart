// import 'dart:math';
//
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/material.dart';
// import 'package:testing/phone_auth/home_screen.dart';
//
// class OtpScreen extends StatefulWidget {
//   String verficationId;
//   OtpScreen({super.key, required this.verficationId});
//
//   @override
//   State<OtpScreen> createState() => _OtpScreenState();
// }
//
// class _OtpScreenState extends State<OtpScreen> {
//   TextEditingController otpController = TextEditingController();
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("Otp Screen"), centerTitle: true),
//
//       body: Column(
//         children: [
//           TextField(
//             controller: otpController,
//             decoration: InputDecoration(
//               hintText: "",
//               border: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(20),
//               ),
//             ),
//           ),
//
//           ElevatedButton(
//             onPressed: () async {
//               try {
//                 PhoneAuthCredential credential =
//                     await PhoneAuthProvider.credential(
//                       verificationId: widget.verficationId,
//                       smsCode: otpController.text.toString(),
//                     );
//                 FirebaseAuth.instance.signInWithCredential(credential).then((value) {
//                   Navigator.push(context, MaterialPageRoute(builder: (context) => HomeScreen(),));
//                 },);
//               } catch (ex) {
//
//                 log(ex.toString() as num);
//               }
//             },
//             child: Text("Otp verify"),
//           ),
//         ],
//       ),
//     );
//   }
// }
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'home_screen.dart';

class OtpScreen extends StatefulWidget {
  final String verificationId;
  const OtpScreen({super.key, required this.verificationId, required String verficationId});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final otpController = TextEditingController();
  final FirebaseAuth _auth = FirebaseAuth.instance;
  bool loading = false;

  Future<void> _verifyOtp() async {
    setState(() => loading = true);
    try {
      PhoneAuthCredential credential = PhoneAuthProvider.credential(
        verificationId: widget.verificationId,
        smsCode: otpController.text.trim(),
      );

      await _auth.signInWithCredential(credential);

      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => const HomeScreen()),
            (route) => false,
      );
    } on FirebaseAuthException catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.message.toString())),
      );
    } finally {
      setState(() => loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Enter OTP")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: otpController,
              decoration: const InputDecoration(labelText: "OTP Code"),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: loading ? null : _verifyOtp,
              child: loading
                  ? const CircularProgressIndicator(color: Colors.white)
                  : const Text("Verify"),
            )
          ],
        ),
      ),
    );
  }
}
