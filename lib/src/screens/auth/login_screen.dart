import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart'; // assuming go_router is used
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ppgc/src/components/Textinput.dart';
import 'package:ppgc/src/routes/routeConstant.dart';
import 'package:ppgc/src/store/AuthProvider.dart';
import 'package:ppgc/src/utils/themeData.dart';

class LoginScreen extends HookConsumerWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final emailController = useTextEditingController();
    final passwordController = useTextEditingController();
    final theme = Theme.of(context); // Access the theme

    final isFilled = useState(false);

    useEffect(() {
      void listener() {
        isFilled.value =
            emailController.text.isNotEmpty &&
            passwordController.text.isNotEmpty;
      }

      emailController.addListener(listener);
      passwordController.addListener(listener);

      return () {
        emailController.removeListener(listener);
        passwordController.removeListener(listener);
      };
    }, [emailController, passwordController]);

    return Scaffold(
      appBar: AppBar(title: const Text('')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 20),
              Center(child: const Text("Hi", style: TextStyle(fontSize: 18))),
              Center(
                child: const Text(
                  "Welcome",
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 25),
                ),
              ),
              const SizedBox(height: 20),
              TextInput(controller: emailController, title: "Email"),
              TextInput(controller: passwordController, title: "Pin"),
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Wrong Password", style: TextStyle(color: Colors.red)),
                  GestureDetector(
                    onTap: () {
                      //TODO navigate to forget password screen
                      context.push('/auth/forgot-password');
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(3.0),
                      child: Text(
                        "Forgot Password",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                ],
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
                              colors: [AppColors.fromColor, AppColors.toColor],
                            )
                            : null,
                    color: isFilled.value ? null : AppColors.grayColor,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  alignment: Alignment.center,
                  child: const Text(
                    'Login',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 10),
              Center(child: Text("Or", style: theme.textTheme.bodyMedium)),
              const SizedBox(height: 20),

              SocialAuth(logo: "assets/auth/apple.png", title: "Apple"),
              const SizedBox(height: 15),

              SocialAuth(logo: "assets/auth/google.png", title: "Google"),

              TextButton(
                onPressed: () {
                  context.push(AppRoutes.register);
                },
                child: Text("Sign up"),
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
