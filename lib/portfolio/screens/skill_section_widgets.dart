import 'package:flutter/material.dart';
import '../models/skill.dart';

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final skills = [
      Skill(name: "Flutter", level: 95, icon: "📱"), // Mobile
      Skill(name: "Dart", level: 92, icon: "🎯"), // Target
      Skill(name: "Firebase", level: 88, icon: "🔥"), // Fire
      Skill(name: "UI/UX", level: 90, icon: "🎨"), // Paint palette
      Skill(name: "REST API", level: 85, icon: "🌐"), // Globe (API / Web)
      Skill(name: "SQLite", level: 85, icon: "🗄️"), // Database
      Skill(name: "MS SQL", level: 70, icon: "💾"), // Floppy disk (storage)
      Skill(name: "Payment Integration", level: 85, icon: "💳"), // Credit card
      Skill(
        name: "Core Java",
        level: 80,
        icon: "☕",
      ), // Coffee (Java logo reference)
      Skill(name: "HTML", level: 85, icon: "📄"), // Page/document
      Skill(name: "CSS", level: 85, icon: "🎀"), // Ribbon (style)
      Skill(name: "JavaScript", level: 85, icon: "⚡"), // Lightning bolt
      Skill(name: "Spring Boot", level: 85, icon: "🌱"), // Seedling (Spring)
      Skill(name: "GraphQL", level: 80, icon: "🔗"), // Linked nodes
    ];

    return Padding(
      padding: const EdgeInsets.all(30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ShaderMask(
            shaderCallback: (bounds) => const LinearGradient(
              colors: [Colors.blue, Colors.cyan],
            ).createShader(bounds),
            child: const Text(
              "Skills & Expertise",
              style: TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(height: 20),
          Wrap(
            spacing: 20,
            runSpacing: 20,
            children: skills.map((s) => _skillCard(s)).toList(),
          ),
        ],
      ),
    );
  }

  Widget _skillCard(Skill skill) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: Container(
        width: 250,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Colors.black87, Colors.grey],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.cyanAccent.withOpacity(0.4)),
          boxShadow: [
            BoxShadow(
              color: Colors.cyan.withOpacity(0.3),
              blurRadius: 10,
              spreadRadius: 2,
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "${skill.icon} ${skill.name}",
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            const SizedBox(height: 10),
            TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: skill.level / 100),
              duration: const Duration(seconds: 2),
              builder: (context, value, _) => LinearProgressIndicator(
                value: value,
                color: Colors.cyanAccent,
                backgroundColor: Colors.white12,
                minHeight: 10,
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              "${skill.level}%",
              style: const TextStyle(color: Colors.cyanAccent),
            ),
          ],
        ),
      ),
    );
  }
}
