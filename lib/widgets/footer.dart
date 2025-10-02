import 'package:flutter/material.dart';

class FooterSection extends StatelessWidget {
  const FooterSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      alignment: Alignment.center,
      color: Colors.grey.shade900,
      child: const Text(
        "© 2025 Praful Dohtare. All rights reserved.",
        style: TextStyle(color: Colors.grey),
      ),
    );
  }
}
