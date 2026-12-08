import 'package:flutter/material.dart';
import 'movie_model.dart';

class MovieDetailPage extends StatefulWidget {
  final Movie movie;

  const MovieDetailPage(this.movie, {super.key});

  @override
  // ignore: library_private_types_in_public_api
  _MovieDetailPageState createState() => _MovieDetailPageState();
}

class _MovieDetailPageState extends State<MovieDetailPage> {
  final double movieAvatarSize = 150.0;
  double _sliderValue = 0.0;

  @override
  void initState() {
    super.initState();

    _sliderValue = widget.movie.rating?.toDouble() ?? 0.0;
  }

  Widget get addYourRating {
    return Column(
      children: <Widget>[
        const Padding(
          padding: EdgeInsets.only(top: 20.0),
          child: Text(
            'Your personal rating',
            style: TextStyle(
              color: Color(0xFF17243A),
              fontSize: 22.0,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(
              vertical: 16.0, horizontal: 16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Flexible(
                flex: 1,
                child: Slider(
                  activeColor: const Color(0xFF2563EB),
                  inactiveColor: const Color(0xFFB8C7D9),
                  thumbColor: const Color(0xFF17243A),
                  min: 0.0,
                  max: 10.0,
                  divisions: 10,
                  value: _sliderValue,
                  onChanged: (newRating) {
                    setState(() {
                      _sliderValue = newRating;
                    });
                  },
                ),
              ),
              Container(
                width: 50.0,
                alignment: Alignment.center,
                child: Text(
                  '${_sliderValue.toInt()}',
                  style: const TextStyle(
                    color: Color(0xFF17243A),
                    fontSize: 25.0,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
        submitRatingButton,
        const SizedBox(height: 20.0),
      ],
    );
  }

  void updateRating() {
    setState(() {
      widget.movie.rating = _sliderValue.toInt();
    });
  }

  Widget get submitRatingButton {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF2563EB),
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(
          horizontal: 32.0,
          vertical: 12.0,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.0),
        ),
      ),
      onPressed: () => updateRating(),
      child: const Text(
        'Submit',
        style: TextStyle(
          fontSize: 16.0,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget get movieImage {
    return Hero(
      tag: widget.movie,
      child: Container(
        height: movieAvatarSize,
        width: movieAvatarSize,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          boxShadow: const [
            BoxShadow(
              offset: Offset(1.0, 2.0),
              blurRadius: 2.0,
              spreadRadius: -1.0,
              color: Color(0x33000000),
            ),
            BoxShadow(
              offset: Offset(2.0, 1.0),
              blurRadius: 3.0,
              spreadRadius: 0.0,
              color: Color(0x24000000),
            ),
            BoxShadow(
              offset: Offset(3.0, 1.0),
              blurRadius: 4.0,
              spreadRadius: 2.0,
              color: Color(0x1f000000),
            )
          ],
          image: widget.movie.imageUrl != null &&
              widget.movie.imageUrl!.isNotEmpty
              ? DecorationImage(
            fit: BoxFit.cover,
            image: NetworkImage(widget.movie.imageUrl!),
          )
              : null,
          color: const Color(0xFF17243A),
        ),
        child: widget.movie.imageUrl == null ||
            widget.movie.imageUrl!.isEmpty
            ? const Icon(
          Icons.movie,
          size: 60,
          color: Colors.white,
        )
            : null,
      ),
    );
  }

  Widget get apiRating {
    return Column(
      children: <Widget>[
        const Text(
          'API rating',
          style: TextStyle(
            color: Color(0xFF17243A),
            fontSize: 20.0,
            fontWeight: FontWeight.bold,
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Icon(
              Icons.star,
              size: 40.0,
              color: Color(0xFFE5A52B),
            ),
            Text(
              '${widget.movie.stars}/10',
              style: const TextStyle(
                color: Color(0xFF17243A),
                fontSize: 30.0,
                fontWeight: FontWeight.bold,
              ),
            )
          ],
        ),
      ],
    );
  }

  Widget get personalRating {
    return Column(
      children: <Widget>[
        const Text(
          'Your saved rating',
          style: TextStyle(
            color: Color(0xFF17243A),
            fontSize: 20.0,
            fontWeight: FontWeight.bold,
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Icon(
              Icons.person,
              size: 35.0,
              color: Color(0xFF2563EB),
            ),
            Text(
              widget.movie.rating == null
                  ? 'Not rated yet'
                  : '${widget.movie.rating}/10',
              style: const TextStyle(
                color: Color(0xFF17243A),
                fontSize: 25.0,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget get movieProfile {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 32.0),
      decoration: const BoxDecoration(
        color: Color(0xFFEAF0F7),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          movieImage,
          Padding(
            padding: const EdgeInsets.only(top: 12.0),
            child: Text(
              widget.movie.name,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Color(0xFF17243A),
                fontSize: 30.0,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Text(
            '${widget.movie.year}',
            style: const TextStyle(
              color: Color(0xFF526176),
              fontSize: 20.0,
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 5.0),
            child: Text(
              widget.movie.genre.join(', '),
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Color(0xFF526176),
                fontSize: 18.0,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 20.0),
            child: apiRating,
          ),
          Padding(
            padding: const EdgeInsets.only(top: 20.0),
            child: personalRating,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(
                horizontal: 20.0, vertical: 20.0),
            child: Text(
              widget.movie.description,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Color(0xFF172033),
                fontSize: 16.0,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEAF0F7),
      appBar: AppBar(
        backgroundColor: const Color(0xFF17243A),
        foregroundColor: Colors.white,
        title: Text('Meet ${widget.movie.name}'),
      ),
      body: ListView(
        children: <Widget>[
          movieProfile,
          addYourRating,
        ],
      ),
    );
  }
}
