import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wanderly/features/auth/providers/auth_provider.dart';
import 'package:wanderly/widget/app_button.dart';

final signInPasswordVisibilityProvider = StateProvider.autoDispose<bool>(
  (ref) => true,
);

class SignInScreen extends ConsumerStatefulWidget {
  const SignInScreen({super.key});

  @override
  ConsumerState<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends ConsumerState<SignInScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  String? validatePassword(String password) {
    if (password.isEmpty) {
      return 'Password tidak boleh kosong';
    }

    if (password.length < 8) {
      return 'Minimal 8 karakter';
    }

    if (password.length > 20) {
      return 'Maksimal 20 karakter';
    }

    if (!RegExp(r'[A-Z]').hasMatch(password)) {
      return 'Harus ada huruf besar';
    }

    if (!RegExp(r'[a-z]').hasMatch(password)) {
      return 'Harus ada huruf kecil';
    }

    if (!RegExp(r'[0-9]').hasMatch(password)) {
      return 'Harus ada angka';
    }

    if (!RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(password)) {
      return 'Harus ada simbol';
    }

    return null;
  }

  String? validateEmail(String email) {
    if (email.isEmpty) {
      return 'Email tidak boleh kosong';
    }

    final emailRegex = RegExp(r'^[\w\-.]+@([\w-]+\.)+[\w-]{2,4}$');

    if (!emailRegex.hasMatch(email)) {
      return 'Format email tidak valid';
    }

    return null;
  }

  Future<void> _handleLogin() async {
    if (!_formKey.currentState!.validate()) return;

    final success = await ref
        .read(authProvider.notifier)
        .login(
          email: emailController.text.trim(),
          password: passwordController.text.trim(),
        );

    if (!mounted) return;

    if (success) {
      final user = ref.read(authProvider).value;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Login berhasil. Halo, ${user?.fullName ?? ''}'),
        ),
      );

      Navigator.pushReplacementNamed(context, '/home');
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Email atau password salah')),
      );
    }
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final obscurePassword = ref.watch(signInPasswordVisibilityProvider);
    final authState = ref.watch(authProvider);
    final isLoading = authState.isLoading;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const Spacer(),
            Image.asset('assets/images/logo.png', width: 300),
            const SizedBox(height: 20),
            Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 40),
                child: Column(
                  children: [
                    Text(
                      "Didn't have account?",
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: isDark ? Colors.white : Colors.black,
                        fontWeight: FontWeight.w800,
                        fontSize: 20,
                      ),
                    ),
                    GestureDetector(
                      onTap: () => Navigator.pushNamed(context, '/register'),
                      child: Text(
                        "create one here!",
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: isDark ? Colors.white : Colors.black,
                          fontWeight: FontWeight.w400,
                          fontSize: 18,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),

                    Form(
                      key: _formKey,
                      child: Column(
                        children: [
                          TextFormField(
                            keyboardType: TextInputType.emailAddress,
                            validator: (value) => validateEmail(value ?? ''),
                            controller: emailController,
                            decoration: InputDecoration(
                              hintText: 'your.email@domain.com',
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                          ),
                          const SizedBox(height: 10),

                          TextFormField(
                            obscureText: obscurePassword,
                            validator: (value) => validatePassword(value ?? ''),
                            controller: passwordController,
                            decoration: InputDecoration(
                              hintText: 'Password',
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              suffixIcon: IconButton(
                                icon: Icon(
                                  obscurePassword
                                      ? Icons.visibility_off
                                      : Icons.visibility,
                                ),
                                onPressed: () {
                                  ref
                                          .read(
                                            signInPasswordVisibilityProvider
                                                .notifier,
                                          )
                                          .state =
                                      !obscurePassword;
                                },
                              ),
                            ),
                          ),

                          const SizedBox(height: 20),

                          AppButton(
                            text: isLoading ? 'Loading...' : 'Continue',
                            onPressed: isLoading ? null : _handleLogin,
                            backgroundColor: isDark
                                ? Colors.white
                                : Colors.black,
                            foregroundColor: isDark
                                ? Colors.black
                                : Colors.white,
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),
                    const SizedBox(height: 20),

                    Row(
                      children: [
                        const Expanded(
                          child: Divider(
                            color: Color.fromRGBO(230, 230, 230, 1),
                          ),
                        ),
                        Text(
                          ' or ',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: const Color.fromRGBO(130, 130, 130, 1),
                          ),
                        ),
                        const Expanded(
                          child: Divider(
                            color: Color.fromRGBO(230, 230, 230, 1),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    AppButton(
                      text: 'Masuk dengan Google',
                      backgroundColor: const Color.fromRGBO(238, 238, 238, 1),
                      foregroundColor: isDark ? Colors.white : Colors.black,
                      icon: Image.asset('assets/images/google.png', width: 28),
                      onPressed: () {},
                    ),
                    const SizedBox(height: 20),

                    AppButton(
                      text: 'Masuk dengan Apple',
                      backgroundColor: const Color.fromRGBO(238, 238, 238, 1),
                      foregroundColor: isDark ? Colors.white : Colors.black,
                      icon: isDark
                          ? Image.asset(
                              'assets/images/apple_white.png',
                              width: 28,
                            )
                          : Image.asset(
                              'assets/images/apple_black.png',
                              width: 28,
                            ),
                      onPressed: () {},
                    ),
                    const SizedBox(height: 20),

                    Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: 'By clicking continue, you agree to our ',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: const Color.fromRGBO(130, 130, 130, 1),
                            ),
                          ),
                          TextSpan(
                            text: 'Terms of Service ',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: isDark ? Colors.white : Colors.black,
                            ),
                          ),
                          TextSpan(
                            text: 'and ',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: const Color.fromRGBO(130, 130, 130, 1),
                            ),
                          ),
                          TextSpan(
                            text: 'Privacy Policy.',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: isDark ? Colors.white : Colors.black,
                            ),
                          ),
                        ],
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
