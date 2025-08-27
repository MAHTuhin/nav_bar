
import 'package:flutter/material.dart';

import '../../../../utils/app_colors.dart';
import '../login_screen/login_screen.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  bool agreeTerms = false;
  bool obscurePassword = true;
  bool obscureConfirmPassword = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 40),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Create Your Account",
              style: TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w500,
                fontSize: 30,
                height: 38 / 30,
                color: Color(0xFF111827),
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              "Join Task Manager today — organize better, work smarter, and stay in control of your day.",
              style: TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w400,
                fontSize: 14,
                height: 20 / 14,
                letterSpacing: -0.01,
                color: Color(0xFF6B7280),
              ),
            ),
            const SizedBox(height: 24),

            _buildTextField(label: "First Name", hint: "e.g. Aowlad "),
            _buildTextField(label: "Last Name", hint: "e.g. Hossain"),
            _buildTextField(label: "Email Address", hint: "Bdcalling@example.com"),
            _buildTextField(label: "Address", hint: "e.g. 1234 Elm Street, Springfield, IL"),

            _buildPasswordField(label: "PassWord", isConfirm: false),
            _buildPasswordField(label: "Confirm Password", isConfirm: true),

            Row(
              children: [
                Checkbox(
                  value: agreeTerms,
                  onChanged: (val) => setState(() => agreeTerms = val!),
                ),
                const Expanded(
                  child: Text(
                    "I agree to the Terms & Conditions and Privacy Policy.",
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 12,
                      color: Color(0xFF344054),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),
            Row(
              children: const [
                Expanded(
                  child: Divider(
                    color: Color(0xFF64748B),
                    thickness: 1.5,
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8.0),
                  child: Text(
                    'OR',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                      color: Color(0xFF0A0E23),
                    ),
                  ),
                ),
                Expanded(
                  child: Divider(
                    color: Color(0xFF64748B),
                    thickness: 1.5,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  "Already have an account? ",
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 14,
                    color: Color(0xFF344054),
                  ),
                ),
                TextButton(
                  onPressed: () {
                    _navigateLogInScreen;
                  },
                  child: const Text('Send again'),
                  style: TextButton.styleFrom(
                    textStyle: TextStyle(
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w500,
                      fontSize: 14,
                      color: Color(0xFF84C000),
                    )
                  ),

                /*GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: const Text(
                    "Log In",
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w500,
                      fontSize: 14,
                      color: Color(0xFF84C000),
                    ),
                  ),
                )*/
                )],
            ),

            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 44,
              child: ElevatedButton(
                onPressed: () {
                  _navigateLogInScreen;
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF84C000),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
                child: const Text(
                  "Continue",
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField({required String label, required String hint}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontFamily: 'Poppins',
            fontWeight: FontWeight.w500,
            fontSize: 14,
            color: colorFirstTitle,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          margin: const EdgeInsets.only(bottom: 16),
          decoration: BoxDecoration(
            color: Color(0xFFF7FFEF),
            borderRadius: BorderRadius.circular(6),
            boxShadow: [
              BoxShadow(
                color: Color(0x1A000000),
                blurRadius: 24,
                offset: Offset(1, 1),
              )
            ],
          ),
          child: TextField(
            decoration: InputDecoration(
              contentPadding: EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              border: InputBorder.none,
              hintText: hint,
              hintStyle: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 16,
                height: 22 / 16,
                letterSpacing: -0.01,
                color: Color(0xFF6B7280),
              ),
            ),
          ),
        ),
      ],
    );
  }
  Widget _buildPasswordField({required String label, required bool isConfirm}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontFamily: 'Poppins',
            fontWeight: FontWeight.w500,
            fontSize: 14,
            color: Color(0xFF111827),
          ),
        ),
        const SizedBox(height: 8),
        Container(
          margin: const EdgeInsets.only(bottom: 16),
          decoration: BoxDecoration(
            color: Color(0xFFF7FFEF),
            borderRadius: BorderRadius.circular(6),
            boxShadow: [
              BoxShadow(
                color: Color(0x1A000000),
                blurRadius: 24,
                offset: Offset(1, 1),
              )
            ],
          ),
          child: TextField(
            obscureText: isConfirm ? obscureConfirmPassword : obscurePassword,
            decoration: InputDecoration(
              contentPadding: EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              border: InputBorder.none,
              hintText: "......",
              hintStyle: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 16,
                height: 22 / 16,
                color: Color(0xFF6B7280),
              ),
              suffixIcon: IconButton(
                icon: Icon(
                  (isConfirm ? obscureConfirmPassword : obscurePassword)
                      ? Icons.visibility_off
                      : Icons.visibility,
                  color: Color(0xFF6B7280),
                ),
                onPressed: () {
                  setState(() {
                    if (isConfirm) {
                      obscureConfirmPassword = !obscureConfirmPassword;
                    } else {
                      obscurePassword = !obscurePassword;
                    }
                  });
                },
              ),
            ),
          ),
        ),
      ],
    );
  }
}




  void _navigateLogInScreen(BuildContext context) {
    Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (context) => LoginScreen()));
  }

