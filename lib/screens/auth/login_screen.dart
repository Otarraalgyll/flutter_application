import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_theme.dart';
import '../../core/widgets/campus_widgets.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_textfield.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _studentIdController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _studentIdController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState?.validate() ?? false) {
      Navigator.pushReplacementNamed(
        context,
        '/dashboard',
        arguments: const {'showWelcome': true},
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CampusColors.background,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 460),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Welcome card: cream-to-sand gradient, illustration panel on top.
                    Container(
                      padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [CampusColors.surface, CampusColors.background],
                        ),
                        borderRadius: BorderRadius.circular(AppRadii.hero),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.06),
                            blurRadius: 18,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          // Illustration panel. Swap the logo for your artwork:
                          // Image.asset('assets/images/login_illustration.png', fit: BoxFit.cover)
                          Container(
                            height: 120,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: CampusColors.surfaceTint,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Icon(Icons.school_rounded, size: 56, color: CampusColors.navy),
                          ),
                          const SizedBox(height: 14),
                          const TagPill('University Student Portal', accent: true),
                          const SizedBox(height: 16),
                          const Text(
                            'Welcome To\nCampus Connect',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: CampusColors.navyText,
                              fontSize: 26,
                              height: 1.15,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 10),
                          const Text.rich(
                            TextSpan(
                              text: 'Log in with your university ',
                              children: [
                                TextSpan(
                                  text: 'Student ID number',
                                  style: TextStyle(fontWeight: FontWeight.w700),
                                ),
                                TextSpan(text: ' to discover clubs and projects.'),
                              ],
                            ),
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: CampusColors.muted,
                              fontSize: 12.5,
                              height: 1.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 26),
                    CustomTextField(
                      label: 'Student ID Number',
                      hint: 'UCPT-ID number',
                      prefixIcon: Icons.badge_outlined,
                      controller: _studentIdController,
                      validator: (v) => v == null || v.trim().isEmpty
                          ? 'Enter your Student ID number'
                          : null,
                    ),
                    const SizedBox(height: 18),
                    CustomTextField(
                      label: 'Password',
                      hint: 'Enter your password',
                      prefixIcon: Icons.lock_outline,
                      obscure: true,
                      controller: _passwordController,
                      validator: (v) =>
                          v == null || v.isEmpty ? 'Enter your password' : null,
                    ),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: TextButton(
                        onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Contact your university to reset your password.'),
                          ),
                        ),
                        child: const Text('Forgot password?'),
                      ),
                    ),
                    const SizedBox(height: 6),
                    CustomButton(
                      label: 'Sign In',
                      icon: Icons.arrow_forward,
                      onPressed: _submit,
                    ),
                    const SizedBox(height: 22),
                    const Text(
                      'New student?',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: CampusColors.muted, fontSize: 12),
                    ),
                    TextButton(
                      onPressed: () => Navigator.pushNamed(context, '/register'),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text('Activate account'),
                          SizedBox(width: 4),
                          Icon(Icons.north_east, size: 13),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _FooterLink('IT Helpdesk'),
                        _Dot(),
                        _FooterLink('Privacy Policy'),
                        _Dot(),
                        _FooterLink('Campus Terms'),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _FooterLink extends StatelessWidget {
  const _FooterLink(this.text);
  final String text;

  @override
  Widget build(BuildContext context) => Text(
        text,
        style: const TextStyle(color: CampusColors.muted, fontSize: 11),
      );
}

class _Dot extends StatelessWidget {
  const _Dot();

  @override
  Widget build(BuildContext context) => const Padding(
        padding: EdgeInsets.symmetric(horizontal: 10),
        child: Text('•', style: TextStyle(color: CampusColors.muted, fontSize: 11)),
      );
}
