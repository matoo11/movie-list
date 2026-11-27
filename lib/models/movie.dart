class Movie {
  final String genre;
  final String imdbRating;
  final String title;
  final String poster;
  final String year;
  final String released;
  final String runtime;
  final String director;
  final String actors;
  final String plot;
  final String language;
  final String country;
  final String awards;

  Movie(
    this.genre,
    this.imdbRating,
    this.title,
    this.poster,
    this.year,
    this.released,
    this.runtime,
    this.director,
    this.actors,
    this.plot,
    this.language,
    this.country,
    this.awards,
  );

  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      json['Genre'],
      json['imdbRating'],
      json['Title'],
      json['Poster'],
      json['Year'],
      json['Released'],
      json['Runtime'],
      json['Director'],
      json['Actors'],
      json['Plot'],
      json['Language'],
      json['Country'],
      json['Awards'],
    );
  }

  double rating() {
    return double.tryParse(imdbRating) ?? 0;
  }
}
