import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

class GallerySection extends StatelessWidget {
  const GallerySection({super.key});

  @override
  Widget build(BuildContext context) {
    final images = [
      "assets/gallery/1.jpg",
      "assets/gallery/2.jpg",
      "assets/gallery/3.jpg",
      "assets/gallery/4.jpg",
      "assets/gallery/5.jpg",
    ];

    return Padding(
      padding: const EdgeInsets.all(30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ShaderMask(
            shaderCallback: (bounds) => const LinearGradient(
              colors: [Colors.green, Colors.teal],
            ).createShader(bounds),
            child: const Text(
              "Gallery",
              style: TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(height: 20),

          // ✅ Masonry Grid (auto responsive)
          MasonryGridView.count(
            crossAxisCount: MediaQuery.of(context).size.width > 900
                ? 4
                : MediaQuery.of(context).size.width > 600
                ? 3
                : 2, // responsive columns
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: images.length,
            itemBuilder: (context, index) {
              return _buildImageCard(images[index]);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildImageCard(String img) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Image.asset(
        img,
        fit: BoxFit.cover, // ✅ fills but keeps aspect ratio
      ),
    );
  }
}
