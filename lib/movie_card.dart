import 'package:flutter/material.dart';
import 'movie_model.dart';
import 'movie_detail_page.dart';

class MovieCard extends StatefulWidget {
  final Movie movie;

  const MovieCard(this.movie, {super.key});

  @override
  // ignore: library_private_types_in_public_api, no_logic_in_create_state
  _MovieCardState createState() => _MovieCardState(movie);
}

class _MovieCardState extends State<MovieCard> {
  Movie movie;
  String? renderUrl;

  _MovieCardState(this.movie);

  @override
  void initState() {
    super.initState();
    renderMoviePic();
  }

  Widget get movieImage {
    if (renderUrl == null || renderUrl!.isEmpty) {
      return Container(
        width: 100.0,
        height: 100.0,
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF17243A),
              Color(0xFF2563EB),
              Color(0xFF526176),
            ],
          ),
        ),
        alignment: Alignment.center,
        child: const Icon(
          Icons.movie,
          color: Colors.white,
          size: 40,
        ),
      );
    }

    var movieAvatar = Hero(
      tag: movie,
      child: Container(
        width: 100.0,
        height: 100.0,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          image: DecorationImage(
            fit: BoxFit.cover,
            image: NetworkImage(renderUrl!),
          ),
        ),
      ),
    );

    return movieAvatar;
  }

  void renderMoviePic() {
    renderUrl = movie.imageUrl;
  }

  Widget get movieCard {
    return Positioned(
      right: 0.0,
      child: SizedBox(
        width: 290,
        height: 140,
        child: Card(
          elevation: 4,
          shadowColor: const Color(0x3317243A),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18.0),
          ),
          color: Colors.white,
          child: Padding(
            padding: const EdgeInsets.only(
              top: 8,
              bottom: 8,
              left: 64,
              right: 8,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: <Widget>[
                Text(
                  widget.movie.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Color(0xFF172033),
                    fontSize: 20.0,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  widget.movie.year.toString(),
                  style: const TextStyle(
                    color: Color(0xFF526176),
                    fontSize: 14.0,
                  ),
                ),
                Row(
                  children: <Widget>[
                    const Icon(
                      Icons.star,
                      color: Color(0xFFE5A52B),
                    ),
                    Text(
                      ': ${widget.movie.stars}/10',
                      style: const TextStyle(
                        color: Color(0xFF172033),
                        fontSize: 14.0,
                        fontWeight: FontWeight.w600,
                      ),
                    )
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  void showMovieDetailPage() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) {
          return MovieDetailPage(movie);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(18.0),
      onTap: () => showMovieDetailPage(),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 16.0,
          vertical: 8.0,
        ),
        child: SizedBox(
          height: 140.0,
          child: Stack(
            children: <Widget>[
              movieCard,
              Positioned(
                top: 7.5,
                child: movieImage,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
