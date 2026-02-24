import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:tasky_u/core/services/preferences_maneger.dart';
import 'package:tasky_u/core/widgets/custom_text_form_field.dart';
import 'package:tasky_u/screens/main_screen.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  final TextEditingController nameController = TextEditingController();

  final GlobalKey<FormState> _key = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: SingleChildScrollView(
            child: Form(
              key: _key,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: 25),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SvgPicture.asset(
                        "assets/images/logoTasky.svg",
                        height: 42,
                        width: 42,
                      ),
                      const SizedBox(width: 16),
                      Text(
                        "Tasky",
                        style: Theme.of(context).textTheme.displayMedium,
                      ),
                    ],
                  ),
                  const SizedBox(height: 108),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Welcome To Tasky",
                        style: Theme.of(context).textTheme.displaySmall,
                      ),
                      const SizedBox(width: 8),
                      SvgPicture.asset("assets/images/hand.svg"),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    "Your productivity journey starts here.",
                    style: Theme.of(
                      context,
                    ).textTheme.displaySmall!.copyWith(fontSize: 16),
                  ),
                  const SizedBox(height: 24),
                  SvgPicture.asset("assets/images/pana.svg"),
                  const SizedBox(height: 28),
                  CustomTextFormField(
                    fieldTittle: "Full Name",
                    controller: nameController,
                    hintText: "e.g. Mahmoud Goda",
                    validator: (String? value) {
                      if (value == null || value.trim().isEmpty) {
                        return "Please Enter Your Name";
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      fixedSize: Size(MediaQuery.of(context).size.width, 40),
                    ),
                    onPressed: () async {
                      await PreferencesManeger().setString(
                        "username",
                        nameController.value.text,
                      );

                      if (_key.currentState?.validate() ?? false) {
                        Navigator.pushReplacement(
                          // ignore: use_build_context_synchronously
                          context,
                          MaterialPageRoute(
                            builder: (context) => const MainScreen(),
                          ),
                        );
                      } else {
                        // ignore: use_build_context_synchronously
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            elevation: 20,
                            backgroundColor: Colors.red,
                            content: Text("Please Enter Your Name"),
                          ),
                        );
                      }
                    },
                    child: const Text("Let’s Get Started"),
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
