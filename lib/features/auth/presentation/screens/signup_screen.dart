import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/utils/logger.dart';
import '../../../../widgets/custom_button.dart';
import '../../../../widgets/custom_text_field.dart';
import '../providers/auth_provider.dart';

class SignupScreen extends ConsumerStatefulWidget {
  const SignupScreen({super.key});

  @override
  ConsumerState<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends ConsumerState<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _handleSignup() async {
    if (_formKey.currentState?.validate() ?? false) {
      final name = _nameController.text.trim();
      final email = _emailController.text.trim();
      final password = _passwordController.text;

      AppLogger.info('Attempting signup for user: $email');

      await ref.read(authStateProvider.notifier).signup(email, password, name);

      if (mounted) {
        final authState = ref.read(authStateProvider);
        if (authState.isAuthenticated) {
          AppLogger.info('Signup successful, navigating to services');
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text(AppConstants.signupSuccessMessage),
              backgroundColor: Colors.green,
            ),
          );
          Future.delayed(const Duration(milliseconds: 500), () {
            if (mounted) {
              Navigator.of(context).pushReplacementNamed('/services');
            }
          });
        } else if (authState.errorMessage != null) {
          AppLogger.error('Signup failed: ${authState.errorMessage}');
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(authState.errorMessage ?? 'Signup failed'),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 600;
    final authState = ref.watch(authStateProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Create Account'),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(AppDimensions.paddingMedium),
          child: Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: isMobile ? double.infinity : 400,
              ),
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const SizedBox(height: AppDimensions.paddingXLarge),
                    Text(
                      'Get Started',
                      style: Theme.of(context).textTheme.displaySmall,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: AppDimensions.paddingSmall),
                    Text(
                      'Create your account to continue',
                      style: Theme.of(context).textTheme.bodyMedium,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: AppDimensions.paddingXLarge),
                    if (authState.errorMessage != null)
                      Container(
                        padding: const EdgeInsets.all(AppDimensions.paddingSmall),
                        margin: const EdgeInsets.only(
                          bottom: AppDimensions.paddingMedium,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.red.shade100,
                          border: Border.all(color: Colors.red),
                          borderRadius: BorderRadius.circular(
                            AppDimensions.radiusMedium,
                          ),
                        ),
                        child: Text(
                          authState.errorMessage!,
                          style: const TextStyle(color: Colors.red),
                        ),
                      ),
                    CustomTextField(
                      label: 'Full Name',
                      hintText: 'Enter your full name',
                      controller: _nameController,
                      validator: (value) =>
                          Validators.validateUsername(value),
                      isRequired: true,
                      textCapitalization: TextCapitalization.words,
                      prefixIcon: Icons.person_outline,
                    ),
                    const SizedBox(height: AppDimensions.paddingMedium),
                    CustomTextField(
                      label: 'Email',
                      hintText: 'Enter your email',
                      keyboardType: TextInputType.emailAddress,
                      controller: _emailController,
                      validator: Validators.validateEmail,
                      isRequired: true,
                      textCapitalization: TextCapitalization.none,
                      prefixIcon: Icons.email_outlined,
                    ),
                    const SizedBox(height: AppDimensions.paddingMedium),
                    CustomTextField(
                      label: 'Password',
                      hintText: 'Enter your password',
                      controller: _passwordController,
                      validator: Validators.validatePassword,
                      isRequired: true,
                      obscureText: true,
                      prefixIcon: Icons.lock_outlined,
                    ),
                    const SizedBox(height: AppDimensions.paddingMedium),
                    CustomTextField(
                      label: 'Confirm Password',
                      hintText: 'Confirm your password',
                      controller: _confirmPasswordController,
                      validator: (value) =>
                          Validators.validatePasswordConfirmation(
                        value,
                        _passwordController.text,
                      ),
                      isRequired: true,
                      obscureText: true,
                      prefixIcon: Icons.lock_outlined,
                    ),
                    const SizedBox(height: AppDimensions.paddingLarge),
                    CustomButton(
                      label: 'Sign Up',
                      onPressed: _handleSignup,
                      isLoading: authState.isLoading,
                    ),
                    const SizedBox(height: AppDimensions.paddingMedium),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Already have an account? ',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        TextButton(
                          onPressed: () {
                            // TODO: Navigate back to login screen
                            Navigator.of(context).pop();
                          },
                          child: const Text('Login'),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppDimensions.paddingXLarge),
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
