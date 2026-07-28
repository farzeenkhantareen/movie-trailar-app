class Constants {
  // TMDB API credentials loaded dynamically from environment
  static const String tmdbApiKey = String.fromEnvironment('TMDB_API_KEY');
  static const String tmdbAccessToken = String.fromEnvironment('TMDB_ACCESS_TOKEN');
  
  static const String tmdbBaseUrl = 'https://api.themoviedb.org/3';
  static const String tmdbImageBaseUrl = 'https://image.tmdb.org/t/p/w500';
  static const String tmdbOriginalImageBaseUrl = 'https://image.tmdb.org/t/p/original';
}
