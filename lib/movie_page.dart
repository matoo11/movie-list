import 'package:flutter/material.dart';
import 'colors.dart';
import 'models/movie.dart';
import 'poster.dart';

class MoviePage extends StatelessWidget {
  final Movie movie;

  const MoviePage({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(movie.title)),
      body: Scrollbar(
        thumbVisibility: true,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: SizedBox(
                    width: 240,
                    height: 355,
                    child: Poster(url: movie.poster),
                  ),
                ),
              ),
              const SizedBox(height: 22),
              Text(movie.title, style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w800)),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  chip(Icons.star_rounded, movie.imdbRating),
                  chip(Icons.calendar_today, movie.year),
                  chip(Icons.schedule, movie.runtime),
                ],
              ),
              const SizedBox(height: 20),
              const Text('Story', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: gold)),
              const SizedBox(height: 6),
              Text(movie.plot, style: const TextStyle(fontSize: 15, height: 1.5)),
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: card,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Column(
                  children: [
                    info('Released', movie.released),
                    info('Genre', movie.genre),
                    info('Director', movie.director),
                    info('Actors', movie.actors),
                    info('Language', movie.language),
                    info('Country', movie.country),
                    info('Awards', movie.awards),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget chip(IconData icon, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: card,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 15, color: gold),
          const SizedBox(width: 5),
          Text(text, style: const TextStyle(fontSize: 13)),
        ],
      ),
    );
  }

  Widget info(String name, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 85,
            child: Text(name, style: const TextStyle(color: soft, fontSize: 14)),
          ),
          Expanded(child: Text(value, style: const TextStyle(fontSize: 14))),
        ],
      ),
    );
  }
}
