import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class LoginScreen extends StatefulWidget {
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool loading = false;

  Future<void> signInWithGoogle() async {
    try {
      setState(() => loading = true);
      final googleUser = await GoogleSignIn().signIn();
      if (googleUser == null) {
        setState(() => loading = false);
        return;
      }
      final googleAuth = await googleUser.authentication;
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );
      await FirebaseAuth.instance.signInWithCredential(credential);
    } catch (e) {
      print('Google sign-in error: $e');
    } finally {
      setState(() => loading = false);
    }
  }

  Future<void> signInWithPhone(BuildContext context) async {
    // This is a simplified flow. Use proper UI to collect phone & OTP.
    final controller = TextEditingController();
    String verificationIdLocal = '';
    await showDialog(context: context, builder: (_) => AlertDialog(
      title: Text('Enter phone (+91...)'),
      content: TextField(controller: controller, keyboardType: TextInputType.phone),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: Text('Cancel')),
        TextButton(onPressed: () => Navigator.pop(context, controller.text), child: Text('Send')),
      ],
    ));
    final phone = controller.text;
    if (phone.isEmpty) return;
    await FirebaseAuth.instance.verifyPhoneNumber(
      phoneNumber: phone,
      verificationCompleted: (PhoneAuthCredential credential) async {
        await FirebaseAuth.instance.signInWithCredential(credential);
      },
      verificationFailed: (e) {
        print('Verification failed: \$e');
      },
      codeSent: (verificationId, resendToken) async {
        verificationIdLocal = verificationId;
        final otpController = TextEditingController();
        await showDialog(context: context, builder: (_) => AlertDialog(
          title: Text('Enter OTP'),
          content: TextField(controller: otpController, keyboardType: TextInputType.number),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: Text('Cancel')),
            TextButton(onPressed: () => Navigator.pop(context, otpController.text), child: Text('Verify')),
          ],
        ));
        final otp = otpController.text.trim();
        if (otp.isEmpty) return;
        final cred = PhoneAuthProvider.credential(verificationId: verificationIdLocal, smsCode: otp);
        await FirebaseAuth.instance.signInWithCredential(cred);
      },
      codeAutoRetrievalTimeout: (id) {},
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Login')),
      body: Center(
        child: loading ? CircularProgressIndicator() : Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton.icon(
              icon: Icon(Icons.g_mobiledata),
              label: Text('Login with Google'),
              onPressed: signInWithGoogle,
            ),
            SizedBox(height: 12),
            ElevatedButton.icon(
              icon: Icon(Icons.phone),
              label: Text('Login with Phone (OTP)'),
              onPressed: () => signInWithPhone(context),
            ),
          ],
        ),
      ),
    );
  }
}
