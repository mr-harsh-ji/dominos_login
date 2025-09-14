import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import 'home_screen.dart';
import 'otp_screen.dart';

class PhoneProvider with ChangeNotifier{

  late final String verificationId;

  var phoneController = TextEditingController();
    late List<TextEditingController> _otpControllers;


  sendOtp(BuildContext context) async {
    await FirebaseAuth.instance.verifyPhoneNumber(
      verificationCompleted:
          (PhoneAuthCredential credential) {},
      verificationFailed: (FirebaseAuthException ex) {},
      codeSent: (String veriId, int? resendToken) {
        verificationId = veriId;
        Navigator.push(context, MaterialPageRoute(
            builder: (context) => OtpScreen(verificationid: verificationId),),
        );
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Otp Sent")));
      },
      timeout: Duration(seconds: 3) ,
      phoneNumber: "+91 ${phoneController.text.toString()}", codeAutoRetrievalTimeout: (String verificationId) {  },
    );
  }

  // in PhoneProvider
// The _otpControllers list has been removed.

  verifyOtp(BuildContext context, String otp) { // <-- Add the 'otp' argument here
    try {
      final smsCode = otp; // <-- Use the otp passed from the screen

      PhoneAuthCredential credential =
      PhoneAuthProvider.credential(
        verificationId: verificationId,
        smsCode: smsCode, // <-- Use the smsCode here
      );
      FirebaseAuth.instance
          .signInWithCredential(credential)
          .then(
            (value) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const HomeScreen(),
            ),
          );
        },
      );
    } catch (ex) {
      log(ex.toString());
    }
  }

}