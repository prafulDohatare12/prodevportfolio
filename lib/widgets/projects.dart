import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:portfolio/portfolio/models/project.dart';
import '../bloc/portfolio_bloc.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final projects = [
      Project(
        name: "E-Commerce Pro",
        desc: "AI-powered shopping with AR try-on",
        color: "purple",
        icon: "🛍️",
        tech: ["Flutter", "Firebase", "AR Core"],
        downloads: "5.2K",
        rating: 4.8,
      ),
      Project(
        name: "FitLife Premium",
        desc: "Smart fitness with ML recommendations",
        color: "blue",
        icon: "💪",
        tech: ["Flutter", "TensorFlow", "Health Kit"],
        downloads: "3.8K",
        rating: 4.9,
      ),
      Project(
        name: "KidsPlayZone",
        desc: "Kids learning with games fun",
        color: "pink",
        icon: "🎭",
        tech: ["Flutter", "Animations"],
        downloads: "0K",
        rating: 0,
      ),
    ];

    return Padding(
      padding: const EdgeInsets.all(30),
      child: Column(
        children: [
          ShaderMask(
            shaderCallback: (bounds) => const LinearGradient(
              colors: [Colors.pink, Colors.purple, Colors.blue],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ).createShader(bounds),
            child: const Text(
              "Featured Projects",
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
            children: projects
                .map((p) => HoverProjectCard(project: p))
                .toList(),
          ),
        ],
      ),
    );
  }
}

class HoverProjectCard extends StatefulWidget {
  final Project project;
  const HoverProjectCard({super.key, required this.project});

  @override
  State<HoverProjectCard> createState() => _HoverProjectCardState();
}

class _HoverProjectCardState extends State<HoverProjectCard> {
  bool _hovering = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovering = true),
      onExit: (_) => setState(() => _hovering = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeOut,
        width: 300,
        height: 360,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: _hovering
                ? [Colors.purpleAccent.shade200, Colors.pinkAccent.shade200]
                : [Colors.grey.shade900, Colors.black],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(20),
          boxShadow: _hovering
              ? [
                  BoxShadow(
                    color: Colors.purpleAccent.withOpacity(0.7),
                    blurRadius: 25,
                    spreadRadius: 3,
                  ),
                ]
              : [],
        ),
        transform: Matrix4.identity()..scale(_hovering ? 1.05 : 1.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Text(
                widget.project.icon,
                style: const TextStyle(fontSize: 50),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              widget.project.name,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              widget.project.desc,
              style: const TextStyle(color: Colors.white70, fontSize: 14),
            ),
            const SizedBox(height: 12),

            // Tech chips
            Wrap(
              spacing: 6,
              runSpacing: 4,
              children: widget.project.tech
                  .map(
                    (t) => Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: Colors.purpleAccent.withOpacity(0.4),
                        ),
                      ),
                      child: Text(
                        t,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),

            const Spacer(),

            // Download button
            GestureDetector(
              onTap: () {
                context.read<PortfolioBloc>().add(
                  DownloadApk(widget.project.name),
                );
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                padding: const EdgeInsets.symmetric(
                  vertical: 12,
                  horizontal: 18,
                ),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Colors.pink, Colors.purple],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: _hovering
                      ? [
                          BoxShadow(
                            color: Colors.pinkAccent.withOpacity(0.6),
                            blurRadius: 15,
                            spreadRadius: 2,
                          ),
                        ]
                      : [],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Icon(Icons.download, color: Colors.white, size: 18),
                    SizedBox(width: 6),
                    Text(
                      "Download APK",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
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
