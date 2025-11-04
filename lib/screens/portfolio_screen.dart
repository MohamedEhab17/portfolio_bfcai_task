import 'package:flutter/material.dart';
import 'package:portfolio_task/widget/custom_elevated_button.dart';

class PortfolioScreen extends StatelessWidget {
  const PortfolioScreen({super.key, required this.name});
  final String name;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 24,
          children: [
            CircleAvatar(
              backgroundColor: Color(0xff21243D),
              radius: 93,
              child: CircleAvatar(
                radius: 90,
                backgroundImage: AssetImage('assets/images/portfolio.jpeg'),
              ),
            ),
            SizedBox(height: 10),
            Text(
              "Hi, I am $name,\nFlutter Developer",
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Color(0xff21243D),
                fontFamily: 'Heebo',
              ),
              textAlign: TextAlign.center,
            ),
            Text(
              "Amet minim mollit non deserunt ullamco est sit aliqua dolor do amet sint. Velit officia consequat duis enim velit mollit. Exercitation veniam consequat sunt nostrud amet.",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                color: Color(0xff21243D),
                fontFamily: 'Heebo',
              ),
            ),
            CustomElevatedButton(text: 'Download Resume', onPressed: () {}),
          ],
        ),
      ),
    );
  }
}
