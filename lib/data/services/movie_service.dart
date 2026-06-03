import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:netflix_design/core/constants/app_constants.dart';
import 'package:netflix_design/data/models/movie_model.dart';

class MovieService {
  final String _apiKey = AppConstants.tmdbApiKey;
  final String _baseUrl = AppConstants.tmdbBaseUrl;

  Future<List<Movie>> getTrendingMovies() async {
    try {
      if (_apiKey == 'YOUR_API_KEY_HERE') {
        // Return dummy data if no API key
        return _getDummyMovies();
      }

      final response = await http.get(
        Uri.parse('$_baseUrl/trending/all/day?api_key=$_apiKey'),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List results = data['results'];
        return results.map((json) => Movie.fromJson(json)).toList();
      } else {
        return _getDummyMovies();
      }
    } catch (e) {
      return _getDummyMovies();
    }
  }

  Future<List<Movie>> getTopRatedMovies() async {
    try {
      if (_apiKey == 'YOUR_API_KEY_HERE') {
        return _getDummyMovies();
      }

      final response = await http.get(
        Uri.parse('$_baseUrl/movie/top_rated?api_key=$_apiKey'),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List results = data['results'];
        return results.map((json) => Movie.fromJson(json)).toList();
      } else {
        return _getDummyMovies();
      }
    } catch (e) {
      return _getDummyMovies();
    }
  }

  List<Movie> _getDummyMovies() {
    return [
      Movie(
        id: 1,
        title: 'Stranger Things',
        posterPath: '/49Wfivq0TVW6rDs7MRE263vyq2R.jpg',
        backdropPath: '/56v2KjIuLpCuCUZp686vU9Sbdm4.jpg',
        voteAverage: 8.7,
        overview: 'When a young boy vanishes, a small town uncovers a mystery involving secret experiments, terrifying supernatural forces and one strange little girl.',
        releaseDate: '2016-07-15',
      ),
      Movie(
        id: 2,
        title: 'The Witcher',
        posterPath: '/z669X9Uf2UvF90XF5h3Xz0U0X3X.jpg',
        backdropPath: '/jBJWreqmYpCX9laS97YnO4S97Yn.jpg',
        voteAverage: 8.2,
        overview: 'Geralt of Rivia, a solitary monster hunter, struggles to find his place in a world where people often prove more wicked than beasts.',
        releaseDate: '2019-12-20',
      ),
      Movie(
        id: 3,
        title: 'Arcane',
        posterPath: '/fqld92u4ktp649kzndvpyv6U96e.jpg',
        backdropPath: '/70YvAmXmZRAqZpZ79pY6S3p6Xp6.jpg',
        voteAverage: 9.1,
        overview: 'Amidst the stark discord of twin cities Piltover and Zaun, two sisters fight on opposite sides of a war between magic technologies and clashing convictions.',
        releaseDate: '2021-11-06',
      ),
      Movie(
        id: 4,
        title: 'The Queen\'s Gambit',
        posterPath: '/zU0LzuS9hlZly9QM1pMC9o73H9.jpg',
        backdropPath: '/34YvAmXmZRAqZpZ79pY6S3p6Xp6.jpg',
        voteAverage: 8.6,
        overview: 'In a 1950s orphanage, a young girl reveals an astonishing talent for chess and begins an unlikely journey to stardom while grappling with addiction.',
        releaseDate: '2020-10-23',
      ),
      Movie(
        id: 5,
        title: 'Squid Game',
        posterPath: '/dDlEmu3EZ0Pgg93K2SVnLCndzpC.jpg',
        backdropPath: '/24YvAmXmZRAqZpZ79pY6S3p6Xp6.jpg',
        voteAverage: 7.8,
        overview: 'Hundreds of cash-strapped players accept a strange invitation to compete in children\'s games. Inside, a tempting prize awaits with deadly high stakes.',
        releaseDate: '2021-09-17',
      ),
      Movie(
        id: 6,
        title: 'Dark',
        posterPath: '/apbr096m9vV6l0Gyd65S59V86eY.jpg',
        backdropPath: '/14YvAmXmZRAqZpZ79pY6S3p6Xp6.jpg',
        voteAverage: 8.4,
        overview: 'A family saga with a supernatural twist, set in a German town, where the disappearance of two young children exposes the relationships among four families.',
        releaseDate: '2017-12-01',
      ),
    ];
  }
}
