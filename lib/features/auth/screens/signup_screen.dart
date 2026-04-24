import 'package:flutter/material.dart';
import '../../../core/constants/colors.dart';
import '../../../core/constants/routes.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/password_validation_item.dart';

/// Screen where users can register for a new account.
/// Includes real-time password validation.
class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final TextEditingController _passwordController = TextEditingController();
  bool _isObscured = true;

  // Validation States
  bool _hasMin8Chars = false;
  bool _has2Numbers = false;
  bool _hasUppercase = false;

  /// Validates password based on length, numeric count, and uppercase presence.
  void _validatePassword(String value) {
    setState(() {
      _hasMin8Chars = value.length >= 8;
      _has2Numbers = value.replaceAll(RegExp(r'[^0-9]'), '').length >= 2;
      _hasUppercase = value.contains(RegExp(r'[A-Z]'));
    });
  }

  @override
  Widget build(BuildContext context) {
    final bool isButtonEnabled = _hasMin8Chars && _has2Numbers && _hasUppercase;

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: const BackButton(color: Colors.black),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Create an account',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: AppColors.textDark,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Excited to have you on board!',
              style: TextStyle(color: AppColors.textGrey),
            ),
            const SizedBox(height: 32),
            const CustomTextField(label: 'Email', hintText: 'Enter your email'),
            const SizedBox(height: 24),
            CustomTextField(
              label: 'Password',
              hintText: 'Create password',
              isPassword: true,
              obscureText: _isObscured,
              controller: _passwordController,
              onChanged: _validatePassword,
              onToggleVisibility: () =>
                  setState(() => _isObscured = !_isObscured),
            ),
            const SizedBox(height: 16),
            ValidationItem(
              title: 'Min 8 characters length',
              isValid: _hasMin8Chars,
            ),
            ValidationItem(title: 'Min 2 numbers', isValid: _has2Numbers),
            ValidationItem(
              title: 'Min 1 uppercase letter',
              isValid: _hasUppercase,
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: isButtonEnabled ? () {} : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryTeal,
                foregroundColor: Colors.white,
                disabledBackgroundColor: Colors.grey[300],
                minimumSize: const Size(double.infinity, 56),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(28),
                ),
              ),
              child: const Text(
                'Create an account',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 24),
            Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('Already have an account? '),
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: const Text(
                      'Log in',
                      style: TextStyle(
                        color: AppColors.primaryTeal,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
