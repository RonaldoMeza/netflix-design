import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:netflix_design/data/models/movie_model.dart';
import 'package:netflix_design/data/services/movie_service.dart';
import 'package:netflix_design/presentation/widgets/movie_card.dart';

class TrendingSection extends StatefulWidget {
  const TrendingSection({super.key});

  @override
  State<TrendingSection> createState() => _TrendingSectionState();
}

class _TrendingSectionState extends State<TrendingSection> {
  final MovieService _movieService = MovieService();
  late Future<List<Movie>> _trendingMovies;

  @override
  void initState() {
    super.initState();
    _trendingMovies = _movieService.getTrendingMovies();
  }

  @override
  Widget build(BuildContext context) {
    final bool isMobile = MediaQuery.of(context).size.width < 800;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: isMobile ? 20 : 60),
          child: Text(
            'Trending Now',
            style: GoogleFonts.aclonica(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
        const SizedBox(height: 20),
        SizedBox(
          height: 280,
          child: FutureBuilder<List<Movie>>(
            future: _trendingMovies,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }
              
              if (snapshot.hasError || !snapshot.hasData) {
                return const Center(child: Text('Error loading movies'));
              }

              final movies = snapshot.data!;
              return ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.symmetric(horizontal: isMobile ? 12 : 52),
                itemCount: movies.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: MovieCard(
                      movie: movies[index],
                      rank: index + 1,
                    ),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }
}
