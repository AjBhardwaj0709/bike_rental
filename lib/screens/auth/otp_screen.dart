import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/auth_provider.dart';

class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final TextEditingController otpController = TextEditingController();

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  bool isLoading = false;

  @override
  void dispose() {
    otpController.dispose();
    super.dispose();
  }

  Future<void> verifyOtp() async {
    if (!formKey.currentState!.validate()) return;

    setState(() {
      isLoading = true;
    });

    final authProvider = context.read<AuthProvider>();

    bool success = await authProvider.verifyOTP(otpController.text.trim());

    setState(() {
      isLoading = false;
    });

    if (!mounted) return;

    if (success) {
      Navigator.pushNamedAndRemoveUntil(context, '/home', (route) => false);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Invalid OTP"),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final mobile = context.watch<AuthProvider>().mobileNumber;

    return Scaffold(
      appBar: AppBar(title: const Text("OTP Verification"), centerTitle: true),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: formKey,
            child: SingleChildScrollView(
              scrollDirection: Axis.vertical,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 30),
              
                  const CircleAvatar(
                    radius: 45,
                    backgroundColor: Color(0xffE8F1FF),
                    child: Icon(Icons.lock_outline, size: 45, color: Colors.blue),
                  ),
              
                  const SizedBox(height: 25),
              
                  const Text(
                    "Verify OTP",
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                  ),
              
                  const SizedBox(height: 10),
              
                  Text(
                    "OTP sent to +91 $mobile",
                    style: const TextStyle(color: Colors.grey, fontSize: 16),
                  ),
              
                  const SizedBox(height: 35),
              
                  TextFormField(
                    controller: otpController,
                    keyboardType: TextInputType.number,
                    maxLength: 4,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 24,
                      letterSpacing: 10,
                      fontWeight: FontWeight.bold,
                    ),
                    decoration: InputDecoration(
                      hintText: "1234",
                      counterText: "",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Enter OTP";
                      }
              
                      if (value.length != 4) {
                        return "Enter 4 digit OTP";
                      }
              
                      return null;
                    },
                  ),
              
                  const SizedBox(height: 15),
              
                  const Text(
                    "Demo OTP : 1234",
                    style: TextStyle(
                      color: Colors.red,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
              
                  const SizedBox(height: 40),
              
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      onPressed: isLoading ? null : verifyOtp,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: isLoading
                          ? const CircularProgressIndicator(color: Colors.white)
                          : const Text(
                              "Verify OTP",
                              style: TextStyle(fontSize: 18),
                            ),
                    ),
                  ),
              
                  const SizedBox(height: 30,),
              
                  TextButton(
                    onPressed: () {
                      otpController.clear();
              
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Demo OTP is 1234")),
                      );
                    },
                    child: const Text("Resend OTP"),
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
