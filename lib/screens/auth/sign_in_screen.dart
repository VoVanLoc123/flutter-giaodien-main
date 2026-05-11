import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../theme/app_theme.dart';
import '../../widgets/auth_header.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_text_field.dart';
import '../../services/api_service.dart';
import '../../services/session.dart';
import 'sign_up_screen.dart';
import '../main/main_screen.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _loading = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _signIn() async {
    setState(() => _loading = true);
    try {
      final response = await ApiService.login(
        email: _emailController.text.trim(),
        password: _passwordController.text.trim(),
      );

      if (response['success'] == true) {
        Session.currentEmail =
            response['data']?['email'] ?? _emailController.text.trim();
        final dynamic userIdValue = response['data']?['id'];
        Session.currentUserId = userIdValue is int
            ? userIdValue
            : int.tryParse('$userIdValue');
        Session.currentToken = response['data']?['token'] as String?;
        if (!mounted) return;
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => const MainScreen()),
          (route) => false,
        );
      } else {
        _showMessage(response['message'] ?? 'Đăng nhập thất bại.');
      }
    } catch (e) {
      _showMessage('Lỗi kết nối. Vui lòng thử lại.');
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            const AuthHeader(height: 200),
            Padding(
              padding: const EdgeInsets.all(32.0), // UI3: Symmetrical padding
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center, // UI3: Centered alignment
                children: [
                  const SizedBox(height: 16),
                  Text(
                    'SIGN IN',
                    style: Theme.of(context).textTheme.displayLarge?.copyWith(
                      letterSpacing: 2,
                      fontSize: 26,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    width: 40,
                    height: 3,
                    color: AppTheme.primaryColor, // UI3: Small divider line
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Please enter your details to sign in',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: AppTheme.textSecondaryColor,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 48),
                  CustomTextField(
                    label: 'Email',
                    hint: 'Enter your email',
                    keyboardType: TextInputType.emailAddress,
                    controller: _emailController,
                  ),
                  const SizedBox(height: 24),
                  CustomTextField(
                    label: 'Password',
                    hint: 'Enter your password',
                    isPassword: true,
                    controller: _passwordController,
                  ),
                  const SizedBox(height: 8),
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () {},
                      child: const Text(
                        'Forgot Password?',
                        style: TextStyle(
                          color: AppTheme.textSecondaryColor,
                          fontSize: 12,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),
                  SizedBox(
                    width: double.infinity,
                    child: CustomButton(
                      text: _loading ? 'SIGNING IN...' : 'CONTINUE',
                      onPressed: _loading ? () {} : _signIn,
                    ),
                  ),
                  const SizedBox(height: 32),
                  const Text(
                    'Social Sign In',
                    style: TextStyle(
                      color: AppTheme.textSecondaryColor,
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildSocialBtn(
                        icon: FontAwesomeIcons.facebookF,
                        color: AppTheme.fbColor,
                        onPressed: () {},
                      ),
                      const SizedBox(width: 16),
                      _buildSocialBtn(
                        icon: FontAwesomeIcons.solidComment,
                        color: AppTheme.kakaoColor,
                        iconColor: AppTheme.textPrimaryColor,
                        onPressed: () {},
                      ),
                      const SizedBox(width: 16),
                      _buildSocialBtn(
                        icon: FontAwesomeIcons.line,
                        color: AppTheme.lineColor,
                        onPressed: () {},
                      ),
                    ],
                  ),
                  const SizedBox(height: 40),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        "Not a member? ",
                        style: TextStyle(
                          color: AppTheme.textSecondaryColor,
                          fontSize: 14,
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const SignUpScreen(),
                            ),
                          );
                        },
                        child: const Text(
                          'Join Now',
                          style: TextStyle(
                            color: AppTheme.primaryColor,
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSocialBtn({
    required IconData icon,
    required Color color,
    Color iconColor = Colors.white,
    required VoidCallback onPressed,
  }) {
    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: 48, // UI3: Slightly wider
        height: 48,
        decoration: BoxDecoration(
          color: color.withOpacity(0.9),
          borderRadius: BorderRadius.circular(12), // UI3: Rounded corners
        ),
        child: Icon(icon, color: iconColor, size: 20),
      ),
    );
  }
}
