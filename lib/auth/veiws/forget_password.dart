import 'package:firebase_intro/auth/services/auth_service.dart';
import 'package:firebase_intro/auth/widgets/custom_button.dart';
import 'package:firebase_intro/auth/widgets/custom_textform_fields.dart';
import 'package:flutter/material.dart';

class ForgetPassword extends StatefulWidget {
  const ForgetPassword({super.key});

  @override
  State<ForgetPassword> createState() => _ForgetPasswordState();
}

class _ForgetPasswordState extends State<ForgetPassword> {
  final TextEditingController email = TextEditingController();
  final formKey = GlobalKey<FormState>();
  final AuthService authService = AuthService();

  @override
  void dispose() {
    email.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Form(
              key: formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    "Forget Your Password? Dont worry we will let you fix it",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 50),

                  CustomTextformFields(
                    obscureText: false,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter your email address';
                      }
                      final emailRegex = RegExp(
                        r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                      );
                      if (!emailRegex.hasMatch(value.trim())) {
                        return 'Please enter a valid email format';
                      }
                      return null;
                    },
                    text: "Email",
                    controller: email,
                    hintText: "Enter Your Mail to send reset Link",
                    prefix: const Icon(Icons.email),
                  ),
                  const SizedBox(height: 16),

                  const SizedBox(height: 24),

                  CustomButton(
                    text: "Reset Password",
                    onTap: () async {
                      await authService.resetPassword(email.text);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("Email has been sent to Spam Folder"),
                          backgroundColor: Colors.lightGreen,
                          duration: Duration(seconds: 2),
                        ),
                      );

                      Navigator.pop(context);
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
