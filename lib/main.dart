import 'package:flutter/material.dart';
import 'dart:async';
import 'movie_model.dart';
import 'movie_list.dart';
import 'new_movie_form.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Movies',
      theme: ThemeData(
        brightness: Brightness.light,
        scaffoldBackgroundColor: const Color(0xFFEAF0F7),
        primaryColor: const Color(0xFF17243A),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2563EB),
          brightness: Brightness.light,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF17243A),
          foregroundColor: Colors.white,
          elevation: 3,
          centerTitle: true,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF2563EB),
            foregroundColor: Colors.white,
          ),
        ),
      ),
      home: const MyHomePage(
        title: 'My Movies',
      ),
    );
  }
}

class MyHomePage extends StatefulWidget {
  final String title;

  const MyHomePage({super.key, required this.title});

  @override
  // ignore: library_private_types_in_public_api
  _MyHomePageState createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  List<Movie> initialMovies = [];

  String selectedGenre = 'All';

  List<String> get availableGenres {
    Set<String> genres = {};

    for (var movie in initialMovies) {
      genres.addAll(movie.genre);
    }

    List<String> result = genres.toList();
    result.sort();

    return ['All', ...result];
  }

  List<Movie> get filteredMovies {
    if (selectedGenre == 'All') {
      return initialMovies;
    }

    return initialMovies.where((movie) {
      return movie.genre.contains(selectedGenre);
    }).toList();
  }

  Future<void> loadMovies() async {
    try {
      List<Movie> movies = await Movie.fetchMovies();

      setState(() {
        initialMovies = movies;
      });
    } catch (exception) {
      print(exception);
    }
  }

  @override
  void initState() {
    super.initState();
    loadMovies();
  }

  Future _showNewMovieForm() async {
    Movie? newMovie = await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (BuildContext context) {
          return const AddMovieFormPage();
        },
      ),
    );

    if (newMovie != null) {
      initialMovies.add(newMovie);
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    var key = GlobalKey<ScaffoldState>();

    return Scaffold(
      key: key,
      appBar: AppBar(
        title: Text(
          widget.title,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF17243A),
        actions: <Widget>[
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: _showNewMovieForm,
          ),
        ],
      ),
      body: Container(
        color: const Color(0xFFEAF0F7),
        child: Column(
          children: [
            // Selector de género
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 12.0,
              ),
              child: Row(
                children: [
                  const Text(
                    'Filter by genre:',
                    style: TextStyle(
                      color: Color(0xFF17243A),
                      fontSize: 16.0,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(width: 12.0),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12.0,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12.0),
                        border: Border.all(
                          color: const Color(0xFFB8C7D9),
                        ),
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          isExpanded: true,
                          value: selectedGenre,
                          dropdownColor: Colors.white,
                          style: const TextStyle(
                            color: Color(0xFF17243A),
                            fontSize: 15.0,
                          ),
                          items: availableGenres.map((String genre) {
                            return DropdownMenuItem<String>(
                              value: genre,
                              child: Text(genre),
                            );
                          }).toList(),
                          onChanged: (String? newGenre) {
                            setState(() {
                              selectedGenre = newGenre!;
                            });
                          },
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: Center(
                child: initialMovies.isEmpty
                    ? const CircularProgressIndicator(
                  color: Color(0xFF2563EB),
                )
                    : filteredMovies.isEmpty
                    ? const Text(
                  'No movies found for this genre',
                  style: TextStyle(
                    color: Color(0xFF526176),
                    fontSize: 16.0,
                  ),
                )
                    : MovieList(filteredMovies),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
