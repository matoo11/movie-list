import 'package:flutter/material.dart';
import 'colors.dart';

class Poster extends StatelessWidget {
  final String url;

  const Poster({super.key, required this.url});

  @override
  Widget build(BuildContext context) {
    return Image.network(
      url,
      fit: BoxFit.cover,
      width: double.infinity,
      height: double.infinity,
      errorBuilder: (context, error, stack) {
        return Container(
          color: const Color(0xFF2A2E35),
          child: const Center(
            child: Icon(Icons.local_movies_outlined, size: 50, color: soft),
          ),
        );
      },
    );
  }
}
