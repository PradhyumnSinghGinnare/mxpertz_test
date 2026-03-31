import 'package:flutter/material.dart';
import 'package:mxpertz_test/pages/signUpPage.dart';
import '../auth/auth_service.dart';
import '../components/my_loading_circle.dart';
import 'otpVerificationScreen.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}
class _LoginPageState extends State<LoginPage> {
  TextEditingController phoneController = TextEditingController();

  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF7F7F7),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [

              // Close Button
              Align(
                alignment: Alignment.topRight,
                child: IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () {},
                ),
              ),

              const SizedBox(height: 10),

              // Logo
              Image.asset(
                "assets/logo.png",
                width: 149.34,
                height: 79.53,
              ),

              const SizedBox(height: 30),

              // Welcome Text
              const Text(
                "Welcome Back!",
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                "Login to continue",
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 16,
                ),
              ),

              const SizedBox(height: 30),

              // Phone Number Field
              TextField(
                controller: phoneController,
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  hintText: "Phone Number",
                  prefixIcon: const Icon(Icons.phone_android),
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding:
                  const EdgeInsets.symmetric(vertical: 16),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 25),

              // GET OTP Button
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: () async {
                    final authService = AuthService();

                    showLoadingCircle(context);

                    await authService.sendOtp(
                      phoneNumber: "+91${phoneController.text}",
                      codeSent: (verificationId) {
                        hideLoadingCircle(context);

                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => OtpVerificationScreen(
                              verificationId: verificationId,
                            ),
                          ),
                        );
                      },
                      onError: (error) {
                        hideLoadingCircle(context);

                        showDialog(
                          context: context,
                          builder: (_) => AlertDialog(
                            title: Text(error),
                          ),
                        );
                      },
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xff2A9DAF),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: const Text(
                    "GET OTP",
                    style: TextStyle(fontSize: 16, color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                ),
              ),

              const SizedBox(height: 40),

              const Text(
                "Or Continue With",
                style: TextStyle(color: Colors.grey),
              ),

              const SizedBox(height: 25),

              /// Social Buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [

                  // Google Button
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.shade200,
                          blurRadius: 6,
                        )
                      ],
                    ),
                    child: Row(
                      children: [
                        Image.asset(
                          "assets/google.png",
                          width: 98.33,
                          height: 57,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(width: 20),

                  // Facebook Button
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.shade200,
                          blurRadius: 6,
                        )
                      ],
                    ),
                    child: Row(
                      children: [
                        Image.asset(
                          "assets/facebook.png",
                          width: 98.33,
                          height: 57,
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const Spacer(),

              // Sign Up
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("Don't have an account? "),
                  GestureDetector(
                    onTap: () {
                      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => CreateAccountScreen()),);
                    },
                    child: const Text(
                      "SIGN UP",
                      style: TextStyle(
                        color: Color(0xff2A9DAF),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  )
                ],
              ),

              const SizedBox(height: 25)
            ],
          ),
        ),
      ),
    );
  }
}