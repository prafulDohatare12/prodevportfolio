import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  @override
  Widget build(BuildContext context) {
    final buttons = [
      {
        "icon": Icons.email,
        "label": "Email",
        "color": Colors.deepPurple,
        "url": "mailto:dohtarep@gmail.com", // 👈 Dummy Email
      },
      {
        "icon": Icons.code,
        "label": "GitHub",
        "color": Colors.black87,
        "url": "https://github.com/prafulDohatare12", // 👈 Dummy GitHub
      },
      {
        "icon": Icons.work,
        "label": "LinkedIn",
        "color": Colors.blue,
        "url":
            "https://www.linkedin.com/in/praful-dohtare-9aab5319a/", // 👈 Dummy LinkedIn
      },
      {
        "icon": Icons.share,
        "label": "Twitter",
        "color": Colors.lightBlue,
        "url": "https://x.com/home", // 👈 Dummy Twitter
      },
    ];

    return Padding(
      padding: const EdgeInsets.all(40),
      child: Column(
        children: [
          ShaderMask(
            shaderCallback: (bounds) => const LinearGradient(
              colors: [Colors.purple, Colors.pink, Colors.blue],
            ).createShader(bounds),
            child: const Text(
              "Let's Create Something Amazing! 🚀",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(height: 30),
          Wrap(
            spacing: 20,
            runSpacing: 20,
            children: buttons.map((btn) => _hoverButton(btn)).toList(),
          ),
        ],
      ),
    );
  }

  Widget _hoverButton(Map<String, dynamic> btn) {
    bool hovering = false;
    return StatefulBuilder(
      builder: (context, setState) {
        return MouseRegion(
          onEnter: (_) => setState(() => hovering = true),
          onExit: (_) => setState(() => hovering = false),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            transform: Matrix4.identity()..scale(hovering ? 1.08 : 1.0),
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: btn["color"],
                padding: const EdgeInsets.symmetric(
                  horizontal: 28,
                  vertical: 16,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                shadowColor: btn["color"],
                elevation: hovering ? 12 : 6,
              ),
              onPressed: () async {
                final Uri uri = Uri.parse(btn["url"]);
                if (await canLaunchUrl(uri)) {
                  await launchUrl(uri, mode: LaunchMode.externalApplication);
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Could not launch ${btn["label"]}")),
                  );
                }
              },
              icon: Icon(btn["icon"], color: Colors.white),
              label: Text(
                btn["label"],
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
