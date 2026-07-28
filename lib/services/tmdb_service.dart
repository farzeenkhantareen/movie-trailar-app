import 'dart:convert';
import 'package:http/http.dart' as http;
import '../core/constants.dart';
import '../models/movie.dart';
import '../models/movie_detail.dart';
import '../models/video.dart';

class TMDBService {
  final Map<String, String> _headers = {
    'Authorization': 'Bearer ${Constants.tmdbAccessToken}',
    'Content-Type': 'application/json;charset=utf-8'
  };

  Future<List<Movie>> getUpcomingMovies() async {
    final response = await http.get(
      Uri.parse('${Constants.tmdbBaseUrl}/movie/upcoming'),
      headers: _headers,
    );

    if (response.statusCode == 200) {
      final json = jsonDecode(response.body);
      final List results = json['results'];
      return results.map((e) => Movie.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load upcoming movies');
    }
  }

  Future<MovieDetail> getMovieDetails(int id) async {
    final response = await http.get(
      Uri.parse('${Constants.tmdbBaseUrl}/movie/$id'),
      headers: _headers,
    );

    if (response.statusCode == 200) {
      return MovieDetail.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to load movie details');
    }
  }

  Future<List<String>> getMovieImages(int id) async {
    final response = await http.get(
      Uri.parse('${Constants.tmdbBaseUrl}/movie/$id/images'),
      headers: _headers,
    );

    if (response.statusCode == 200) {
      final json = jsonDecode(response.body);
      final List backdrops = json['backdrops'] ?? [];
      return backdrops
          .map((e) => e['file_path'] as String)
          .toList();
    } else {
      throw Exception('Failed to load movie images');
    }
  }

  Future<List<Video>> getMovieVideos(int id) async {
    final response = await http.get(
      Uri.parse('${Constants.tmdbBaseUrl}/movie/$id/videos'),
      headers: _headers,
    );

    if (response.statusCode == 200) {
      final json = jsonDecode(response.body);
      final List results = json['results'] ?? [];
      return results.map((e) => Video.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load movie videos');
    }
  }

  Future<List<Movie>> searchMovies(String query) async {
    final response = await http.get(
      Uri.parse('${Constants.tmdbBaseUrl}/search/movie?query=${Uri.encodeComponent(query)}'),
      headers: _headers,
    );

    if (response.statusCode == 200) {
      final json = jsonDecode(response.body);
      final List results = json['results'] ?? [];
      return results.map((e) => Movie.fromJson(e)).toList();
    } else {
      throw Exception('Failed to search movies');
    }
  }
}
