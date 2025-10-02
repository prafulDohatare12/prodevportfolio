import 'package:flutter/material.dart';

class SideNav extends StatelessWidget {
  final String active;
  final Function(String) onSelect;

  const SideNav({super.key, required this.active, required this.onSelect});

  final sections = const ["About", "Skills", "Projects", "Gallery", "Contact"];

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 180,
      color: Colors.grey.shade900,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: sections.map((s) {
          final isActive = active == s;
          return GestureDetector(
            onTap: () => onSelect(s), // 👈 call back
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
              padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
              decoration: BoxDecoration(
                color: isActive ? Colors.purple : Colors.transparent,
                borderRadius: BorderRadius.circular(12),
                boxShadow: isActive
                    ? [
                        BoxShadow(
                          color: Colors.purpleAccent.withOpacity(0.6),
                          blurRadius: 12,
                        ),
                      ]
                    : [],
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.circle,
                    size: 8,
                    color: isActive ? Colors.white : Colors.grey,
                  ),
                  const SizedBox(width: 10),
                  Text(
                    s,
                    style: TextStyle(
                      color: isActive ? Colors.white : Colors.grey,
                      fontWeight: isActive
                          ? FontWeight.bold
                          : FontWeight.normal,
                    ),
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
