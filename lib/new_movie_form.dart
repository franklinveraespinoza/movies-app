import 'package:flutter/material.dart';
import 'movie_model.dart';

class AddMovieFormPage extends StatefulWidget {
  const AddMovieFormPage({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _AddMovieFormPageState createState() => _AddMovieFormPageState();
}

class _AddMovieFormPageState extends State<AddMovieFormPage> {
  TextEditingController nameController = TextEditingController();

  void submitMovie(BuildContext context) {
    if (nameController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          backgroundColor: Color(0xFFB91C1C),
          content: Text('You forgot to insert the movie name'),
        ),
      );
    } else {
      var newMovie = Movie(nameController.text);
      Navigator.of(context).pop(newMovie);
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEAF0F7),
      appBar: AppBar(
        title: const Text(
          'Add a new movie',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: const Color(0xFF17243A),
        foregroundColor: Colors.white,
      ),
      body: Container(
        color: const Color(0xFFEAF0F7),
        child: Padding(
          padding: const EdgeInsets.symmetric(
              vertical: 24.0, horizontal: 32.0),
          child: Column(
            children: [
              const Text(
                'Add your favourite movie',
                style: TextStyle(
                  color: Color(0xFF17243A),
                  fontSize: 22.0,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 24.0),
              Padding(
                padding: const EdgeInsets.only(bottom: 8.0),
                child: TextField(
                  controller: nameController,
                  style: const TextStyle(
                    color: Color(0xFF172033),
                    decoration: TextDecoration.none,
                  ),
                  decoration: InputDecoration(
                    labelText: 'Movie Name',
                    labelStyle: const TextStyle(
                      color: Color(0xFF526176),
                    ),
                    filled: true,
                    fillColor: Colors.white,
                    prefixIcon: const Icon(
                      Icons.movie,
                      color: Color(0xFF2563EB),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.0),
                      borderSide: BorderSide.none,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.0),
                      borderSide: const BorderSide(
                        color: Color(0xFFB8C7D9),
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.0),
                      borderSide: const BorderSide(
                        color: Color(0xFF2563EB),
                        width: 2.0,
                      ),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Builder(
                  builder: (context) {
                    return ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF2563EB),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 28.0,
                          vertical: 14.0,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.0),
                        ),
                      ),
                      onPressed: () => submitMovie(context),
                      child: const Text(
                        'Submit Movie',
                        style: TextStyle(
                          fontSize: 16.0,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    );
                  },
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
