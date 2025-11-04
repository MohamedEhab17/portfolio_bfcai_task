import 'package:flutter/material.dart';
import 'package:portfolio_task/screens/portfolio_screen.dart';
import 'package:portfolio_task/widget/custom_elevated_button.dart';
import 'package:portfolio_task/widget/custom_text_form_field.dart';

// ignore: must_be_immutable
class WelcomeScreen extends StatelessWidget {
  WelcomeScreen({super.key});
  TextEditingController nameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Form(
          key: formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 16,
            children: [
              Text(
                'Welcome to the Portfolio App',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xff21243D),
                  fontFamily: 'Heebo',
                ),
              ),
              CustomTextFormField(
                nameController: nameController,
                hintText: 'Enter your name',
                icon: Icons.person,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your name';
                  }
                  return null;
                },
              ),
              CustomTextFormField.password(
                nameController: passwordController,
                hintText: 'Enter your password',
                icon: Icons.lock,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your password';
                  }
                  if (value.length < 6) {
                    return 'Password must be at least 6 characters long';
                  }
                  return null;
                },
              ),
              CustomElevatedButton(
                text: 'Get Started',
                buttonWidth: double.infinity,
                onPressed: () {
                  if (!formKey.currentState!.validate()) {
                    return;
                  }
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          PortfolioScreen(name: nameController.text),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
