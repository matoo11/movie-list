import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'colors.dart';
import 'models/movie.dart';
import 'movie_page.dart';
import 'poster.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late Future<List<Movie>> movies;
  String search = '';

  @override
  void initState() {
    super.initState();
    movies = loadMovies();
  }

  Future<List<Movie>> loadMovies() async {
    String text = await rootBundle.loadString('assets/movies.json');
    List data = jsonDecode(text);

    List<Movie> list = [];
    for (var item in data) {
      list.add(Movie.fromJson(item));
    }

    list.sort((a, b) => b.rating().compareTo(a.rating()));
    return list;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 70,
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('MovieList', style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800)),
            Text('what are we watching tonight?', style: TextStyle(fontSize: 13, color: soft)),
          ],
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(64),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search a movie...',
                hintStyle: const TextStyle(color: soft),
                prefixIcon: const Icon(Icons.search, color: soft),
                filled: true,
                fillColor: card,
                isDense: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
              ),
              onChanged: (value) {
                setState(() {
                  search = value;
                });
              },
            ),
          ),
        ),
      ),
      body: FutureBuilder<List<Movie>>(
        future: movies,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const Center(child: Text('Could not load the movies'));
          }
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          List<Movie> found = [];
          for (var m in snapshot.data!) {
            if (m.title.toLowerCase().contains(search.toLowerCase())) {
              found.add(m);
            }
          }

          if (found.isEmpty) {
            return const Center(
              child: Text('Nothing here, try another name', style: TextStyle(color: soft)),
            );
          }

          return GridView.builder(
            padding: const EdgeInsets.fromLTRB(14, 4, 14, 14),
            itemCount: found.length,
            gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: 230,
              mainAxisSpacing: 16,
              crossAxisSpacing: 14,
              childAspectRatio: 0.58,
            ),
            itemBuilder: (context, i) {
              return movieCard(found[i]);
            },
          );
        },
      ),
    );
  }

  Widget movieCard(Movie m) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => MoviePage(movie: m)),
        );
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: Stack(
                children: [
                  Poster(url: m.poster),
                  Positioned(
                    top: 8,
                    right: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.black87,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.star_rounded, color: gold, size: 16),
                          const SizedBox(width: 3),
                          Text(m.imdbRating, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            m.title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 2),
          Text(
            m.genre,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 12, color: soft),
          ),
        ],
      ),
    );
  }
}
