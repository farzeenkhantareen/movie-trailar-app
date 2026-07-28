import 'package:flutter/material.dart';
import '../services/tmdb_service.dart';
import '../models/movie.dart';
import '../core/constants.dart';
import 'movie_detail_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({Key? key}) : super(key: key);

  @override
  _SearchScreenState createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TMDBService _tmdbService = TMDBService();
  final TextEditingController _searchController = TextEditingController();
  List<Movie> _searchResults = [];
  bool _isLoading = false;
  String _errorMessage = '';

  // Dummy genres for design
  final List<Map<String, String>> _dummyGenres = [
    {'name': 'Comedies', 'img': 'https://image.tmdb.org/t/p/w500/8uO0gUM8aNqYLs1OsTBQiOmInvx.jpg'},
    {'name': 'Crime', 'img': 'https://image.tmdb.org/t/p/w500/rSPw7tgCH9c6NqICZef4kZjFOQ5.jpg'},
    {'name': 'Family', 'img': 'https://image.tmdb.org/t/p/w500/1RRFOeHhI2vXw92Qe6iM1p649qJ.jpg'},
    {'name': 'Documentaries', 'img': 'https://image.tmdb.org/t/p/w500/xVbppM1ao7pz3B2KkH2oP0vO540.jpg'},
    {'name': 'Dramas', 'img': 'https://image.tmdb.org/t/p/w500/7RyHsO4yDXtBv1zUU3mTpHeQ0d5.jpg'},
    {'name': 'Fantasy', 'img': 'https://image.tmdb.org/t/p/w500/5aGhaIHYuQbqlHWvWYqSmE3TcUZA.jpg'},
    {'name': 'Holidays', 'img': 'https://image.tmdb.org/t/p/w500/A31X2MevC58VIV9qL7I0eY3S81x.jpg'},
    {'name': 'Horror', 'img': 'https://image.tmdb.org/t/p/w500/r1ZEwGDeO11YgHn1n0r4dGtzr0R.jpg'},
    {'name': 'Sci-Fi', 'img': 'https://image.tmdb.org/t/p/w500/62hcEhe4oU5w5TWe6z8pB8Q5o.jpg'},
    {'name': 'Thriller', 'img': ''}, // Blank to test gray box in design
  ];

  void _searchMovies(String query) async {
    if (query.trim().isEmpty) {
      setState(() {
        _searchResults = [];
        _errorMessage = '';
      });
      return;
    }

    setState(() {
      _isLoading = true;
      _errorMessage = '';
    });

    try {
      final results = await _tmdbService.searchMovies(query);
      setState(() {
        _searchResults = results;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _errorMessage = e.toString();
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    bool isSearching = _searchController.text.isNotEmpty;
    return Scaffold(
      backgroundColor: const Color(0xFFF6F6FA),
      body: SafeArea(
        child: Column(
          children: [
            // Custom App Bar / Search Bar Area
            Container(
              color: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              child: Row(
                children: [
                  if (isSearching)
                    IconButton(
                      icon: const Icon(Icons.arrow_back_ios, color: Color(0xFF202C43), size: 20),
                      onPressed: () {
                        setState(() {
                           _searchController.clear();
                           _searchMovies('');
                        });
                      },
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                    ),
                  if (isSearching)
                     const SizedBox(width: 8),
                  Expanded(
                    child: Container(
                      height: 52,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF2F2F6),
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: TextField(
                        controller: _searchController,
                        onChanged: (val) {
                           _searchMovies(val);
                        },
                        decoration: InputDecoration(
                          hintText: 'TV shows, movies and more',
                          hintStyle: const TextStyle(color: Color(0xFF8F8F8F)),
                          prefixIcon: const Icon(Icons.search, color: Color(0xFF202C43)),
                          suffixIcon: isSearching ? IconButton(
                            icon: const Icon(Icons.close, color: Color(0xFF202C43)),
                            onPressed: () {
                              _searchController.clear();
                              _searchMovies('');
                            },
                          ) : null,
                          border: InputBorder.none,
                          contentPadding: const EdgeInsets.symmetric(vertical: 16),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            
            Expanded(
              child: isSearching ? _buildSearchResults() : _buildGenresGrid(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGenresGrid() {
    return GridView.builder(
      padding: const EdgeInsets.all(20),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 160 / 100,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
      ),
      itemCount: _dummyGenres.length,
      itemBuilder: (context, index) {
        final genre = _dummyGenres[index];
        final bool hasImage = genre['img'] != null && genre['img']!.isNotEmpty;
        return Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: hasImage ? Colors.grey[800] : Colors.grey[400],
            image: hasImage ? DecorationImage(
              image: NetworkImage(genre['img']!),
              fit: BoxFit.cover,
            ) : null,
          ),
          alignment: Alignment.bottomLeft,
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              gradient: hasImage ? LinearGradient(
                colors: [Colors.black.withOpacity(0.7), Colors.transparent],
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
              ) : null,
            ),
            child: Text(
              genre['name']!,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildSearchResults() {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_errorMessage.isNotEmpty) {
      return Center(child: Text('Error: $_errorMessage', style: const TextStyle(color: Colors.red)));
    }
    if (_searchResults.isEmpty) {
      return const Center(child: Text('No results found.'));
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
               Text('Top Results', style: const TextStyle(fontWeight: FontWeight.w500, color: Color(0xFF202C43), fontSize: 16)),
               const SizedBox(height: 8),
               Container(height: 1, color: Colors.grey.withOpacity(0.3)),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            itemCount: _searchResults.length,
            itemBuilder: (context, index) {
              final movie = _searchResults[index];
              final posterUrl = movie.backdropPath != null 
                  ? '${Constants.tmdbImageBaseUrl}${movie.backdropPath}'
                  : null;

              return Padding(
                padding: const EdgeInsets.only(bottom: 20),
                child: GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => MovieDetailScreen(movieId: movie.id),
                      ),
                    );
                  },
                  child: Row(
                    children: [
                      Container(
                        width: 130,
                        height: 100,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: Colors.grey[300],
                          image: posterUrl != null ? DecorationImage(
                            image: NetworkImage(posterUrl),
                            fit: BoxFit.cover,
                          ) : null,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              movie.title,
                              style: const TextStyle(
                                color: Color(0xFF202C43),
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 6),
                            // Random genre mock for UI
                            const Text(
                              'Fantasy', 
                              style: TextStyle(
                                color: Color(0xFFDBDBDF),
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.more_horiz, color: Colors.lightBlue),
                        onPressed: () {},
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
