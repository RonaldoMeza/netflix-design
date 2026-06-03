class AppConstants {
  static const String tmdbApiKey = 'f9980777f610991a8c00b0183db9404c'; // User can replace this
  static const String tmdbBaseUrl = 'https://api.themoviedb.org/3';
  static const String tmdbImageBaseUrl = 'https://image.tmdb.org/t/p/original';
  static const String tmdbPosterBaseUrl = 'https://image.tmdb.org/t/p/w500';
  
  // Static movie data for demo if API key is not provided
  static const List<Map<String, String>> demoMovies = [
    {
      'title': 'The Witcher',
      'poster': 'https://image.tmdb.org/t/p/w500/z669X9Uf2UvF90XF5h3Xz0U0X3X.jpg',
      'backdrop': 'https://image.tmdb.org/t/p/original/jBJWreqmYpCX9laS97YnO4S97Yn.jpg',
      'rating': '8.2',
    },
    {
      'title': 'Stranger Things',
      'poster': 'https://image.tmdb.org/t/p/w500/49Wfivq0TVW6rDs7MRE263vyq2R.jpg',
      'backdrop': 'https://image.tmdb.org/t/p/original/56v2KjIuLpCuCUZp686vU9Sbdm4.jpg',
      'rating': '8.7',
    },
    {
      'title': 'The Crown',
      'poster': 'https://image.tmdb.org/t/p/w500/17997O6VpZp6Xp6Xp6Xp6Xp6Xp6.jpg',
      'backdrop': 'https://image.tmdb.org/t/p/original/m99p9Vp6Xp6Xp6Xp6Xp6Xp6Xp6.jpg',
      'rating': '8.4',
    },
    {
      'title': 'Black Mirror',
      'poster': 'https://image.tmdb.org/t/p/w500/7997O6VpZp6Xp6Xp6Xp6Xp6Xp6.jpg',
      'backdrop': 'https://image.tmdb.org/t/p/original/n99p9Vp6Xp6Xp6Xp6Xp6Xp6Xp6.jpg',
      'rating': '8.8',
    },
  ];
}
