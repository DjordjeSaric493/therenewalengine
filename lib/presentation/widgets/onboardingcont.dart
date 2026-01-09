import 'package:flutter/material.dart';

class OnboardingItem {
  final String title;
  final String body;
  final String imagePath;
  const OnboardingItem({
    required this.title,
    required this.body,
    required this.imagePath,
  });
}

class OnboardingContent extends StatelessWidget {
  final OnboardingItem item;

  const OnboardingContent({required this.item, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset(item.imagePath, height: 500, fit: BoxFit.contain),
        const SizedBox(height: 40),
        Text(
          item.title,
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
          child: Text(
            item.body,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16, color: Colors.grey[600]),
          ),
        ),
      ],
    );
  }
}
