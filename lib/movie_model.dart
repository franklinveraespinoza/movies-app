import 'dart:convert';
import 'dart:io';
import 'dart:async';

class Movie {
  final int? id;
  final String name;
  String? imageUrl;
  String description;
  int year;
  List<String> genre;
  double stars;
  int? rating;

  Movie(
      this.name, {
        this.id,
        this.imageUrl,
        this.description = '',
        this.year = 0,
        this.genre = const [],
        this.stars = 0.0,
        this.rating,
      });

  static Future<List<Movie>> fetchMovies() async {
    HttpClient http = HttpClient();

    try {
      var uri = Uri.https('devsapihub.com', '/api-movies');

      var request = await http.getUrl(uri);
      var response = await request.close();
      var responseBody =
      await response.transform(utf8.decoder).join();

      if (response.statusCode != 200) {
        throw HttpException(
          'Error al consultar la API: ${response.statusCode}',
        );
      }

      List data = json.decode(responseBody);

      List<Movie> movies = [];

      for (var item in data) {
        Movie movie = Movie(
          item['title'],
          id: item['id'],
          imageUrl: item['image_url'],
          description: item['description'] ?? '',
          year: item['year'] ?? 0,
          genre: List<String>.from(item['genre'] ?? []),
          stars: (item['stars'] as num).toDouble(),
        );

        movies.add(movie);
      }

      return movies;
    } catch (exception) {
      throw Exception('Error al cargar las películas: $exception');
    } finally {
      http.close();
    }
  }
}
