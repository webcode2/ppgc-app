import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ppgc/src/components/Textinput.dart' as MyTextInput;
import 'package:ppgc/src/store/AuthProvider.dart';
import 'package:ppgc/src/utils/themeData.dart';

class RegisterScreen extends HookConsumerWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final emailController = useTextEditingController();
    final nameController = useTextEditingController();
    final passwordController = useTextEditingController();
    final theme = Theme.of(context); // Access the theme

    final isFilled = useState(false);

    useEffect(() {
      void listener() {
        isFilled.value =
            emailController.text.isNotEmpty &&
            nameController.text.isNotEmpty &&
            passwordController.text.isNotEmpty;
      }

      emailController.addListener(listener);
      nameController.addListener(listener);
      passwordController.addListener(listener);

      return () {
        emailController.removeListener(listener);
        nameController.removeListener(listener);
        passwordController.removeListener(listener);
      };
    }, [emailController, nameController, passwordController]);

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text(''),
        surfaceTintColor: Colors.transparent,
        backgroundColor: Colors.transparent,
        systemOverlayStyle: const SystemUiOverlayStyle(
          statusBarIconBrightness:
              Brightness.dark, // makes icons visible on dark background
        ),
      ),
      body: LayoutBuilder(
        builder:
            (context, constraints) => ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: Column(
                children: [
                  Image.asset(
                    'assets/auth/reg_header.png', // Replace with your image asset
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.topCenter,
                  ),
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.only(
                        left: 20,
                        right: 20,
                        bottom: 30,
                      ),

                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Center(
                            child: const Text(
                              "Hi",
                              style: TextStyle(fontSize: 18),
                            ),
                          ),
                          Center(
                            child: const Text(
                              "Welcome",
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 25,
                              ),
                            ),
                          ),
                          const SizedBox(height: 20),
                          MyTextInput.TextInput(
                            controller: emailController,
                            title: "Email",
                          ),
                          MyTextInput.TextInput(
                            controller: nameController,
                            title: "Full name",
                          ),
                          MyTextInput.TextInput(
                            controller: passwordController,
                            title: "Pin",
                          ),
                          Padding(
                            padding: const EdgeInsets.only(top: 0, bottom: 10),
                            child: Text(
                              "Email already exist",
                              style: TextStyle(color: Colors.red, fontSize: 12),
                            ),
                          ),
                          RichText(
                            text: TextSpan(
                              style: TextStyle(
                                color: Colors.black, // default text color
                                fontSize: 12,
                              ),
                              children: [
                                const TextSpan(
                                  text:
                                      "By selecting ‘Agree and sign up’, I agree to the ",
                                ),
                                TextSpan(
                                  text: "PPGC Terms ",
                                  style: const TextStyle(color: Colors.blue),
                                  // Optionally make it tappable:
                                  recognizer:
                                      TapGestureRecognizer()
                                        ..onTap = () {
                                          // Handle PPGC Terms tap
                                        },
                                ),
                                const TextSpan(text: "and "),
                                TextSpan(
                                  text: "Services Agreement. ",
                                  style: const TextStyle(color: Colors.blue),
                                  recognizer:
                                      TapGestureRecognizer()
                                        ..onTap = () {
                                          // Handle Services Agreement tap
                                        },
                                ),
                                const TextSpan(
                                  text:
                                      "Find out more about how we use and protect your data in our ",
                                ),
                                TextSpan(
                                  text: "Privacy Policy.",
                                  style: const TextStyle(color: Colors.blue),
                                  recognizer:
                                      TapGestureRecognizer()
                                        ..onTap = () {
                                          // Handle Privacy Policy tap
                                        },
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 25),
                          GestureDetector(
                            onTap:
                                isFilled.value
                                    ? () {
                                      ref
                                          .read(authProvider.notifier)
                                          .login(
                                            emailController.text,
                                            passwordController.text,
                                          );
                                      context.go('/auth/forgot-password');
                                    }
                                    : null,
                            child: Container(
                              height: 50,
                              decoration: BoxDecoration(
                                gradient:
                                    isFilled.value
                                        ? LinearGradient(
                                          colors: [
                                            AppColors.fromColor,
                                            AppColors.toColor,
                                          ],
                                        )
                                        : null,
                                color:
                                    isFilled.value ? null : AppColors.grayColor,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              alignment: Alignment.center,
                              child: const Text(
                                'Agree and Sign up',
                                style: TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          ),

                          const SizedBox(height: 10),
                          Center(
                            child: Text(
                              "Or",
                              style: theme.textTheme.bodyMedium,
                            ),
                          ),
                          const SizedBox(height: 20),

                          SocialAuth(
                            logo: "assets/auth/apple.png",
                            title: "Apple",
                          ),
                          const SizedBox(height: 15),

                          SocialAuth(
                            logo: "assets/auth/google.png",
                            title: "Google",
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
      ),
    );
  }
}

class SocialAuth extends StatelessWidget {
  const SocialAuth({super.key, required this.logo, required this.title});
  final String logo;
  final String title;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ButtonStyle(
        backgroundColor:
            title == "Google"
                ? WidgetStatePropertyAll(AppColors.lightGrayColor)
                : WidgetStatePropertyAll(Colors.black),
        padding: WidgetStatePropertyAll(EdgeInsets.symmetric(vertical: 8)),
        shape: WidgetStatePropertyAll(
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
      ),
      onPressed: () {},
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Image.asset(logo, height: 40),
          SizedBox(width: 8),
          Text(
            ("Continue with $title"),
            style: TextStyle(
              color: title == "Google" ? Colors.black54 : Colors.white,
              fontWeight: FontWeight.w600,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }
}
