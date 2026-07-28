import 'package:flutter/material.dart';
import '../models/movie_detail.dart';
import '../models/video.dart';
import '../services/tmdb_service.dart';
import '../core/constants.dart';
import 'trailer_screen.dart';
import 'ticket_selection_screen.dart';

class MovieDetailScreen extends StatefulWidget {
  final int movieId;

  const MovieDetailScreen({Key? key, required this.movieId}) : super(key: key);

  @override
  _MovieDetailScreenState createState() => _MovieDetailScreenState();
}

class _MovieDetailScreenState extends State<MovieDetailScreen> {
  final TMDBService _tmdbService = TMDBService();
  late Future<MovieDetail> _movieDetail;
  late Future<List<Video>> _movieVideos;

  @override
  void initState() {
    super.initState();
    _movieDetail = _tmdbService.getMovieDetails(widget.movieId);
    _movieVideos = _tmdbService.getMovieVideos(widget.movieId);
  }

  void _playTrailer(List<Video> videos) {
    if (videos.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No trailer available.')),
      );
      return;
    }
    final trailer = videos.firstWhere(
      (v) => v.site.toLowerCase() == 'youtube' && v.type.toLowerCase() == 'trailer',
      orElse: () => videos.firstWhere(
        (v) => v.site.toLowerCase() == 'youtube',
        orElse: () => videos.first,
      ),
    );

    if (trailer.site.toLowerCase() == 'youtube') {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => TrailerScreen(videoKey: trailer.key),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Trailer is not on YouTube.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: FutureBuilder<MovieDetail>(
        future: _movieDetail,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}', style: const TextStyle(color: Colors.red)));
          } else if (!snapshot.hasData) {
            return const Center(child: Text('No details found.'));
          }

          final movie = snapshot.data!;
          final backdropUrl = movie.backdropPath != null 
              ? '${Constants.tmdbOriginalImageBaseUrl}${movie.backdropPath}'
              : null;

          // Palette for genre chips
          final List<Color> chipColors = [
            const Color(0xFF15D2BC), // Teal
            const Color(0xFFE26CA5), // Pink
            const Color(0xFF564CA3), // Purple
            const Color(0xFFCD9D0F), // Yellow
          ];

          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top Header Image Section
                Container(
                  height: 480, // Approximate height from design
                  decoration: BoxDecoration(
                    color: Colors.grey[900],
                    image: backdropUrl != null
                        ? DecorationImage(
                            image: NetworkImage(backdropUrl),
                            fit: BoxFit.cover,
                          )
                        : null,
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Colors.black.withOpacity(0.8), Colors.transparent],
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                        stops: const [0.0, 0.4],
                      ),
                    ),
                    child: SafeArea(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            // Back button
                            Row(
                              children: [
                                GestureDetector(
                                  onTap: () => Navigator.pop(context),
                                  child: const Row(
                                    children: [
                                      Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
                                      Text(
                                        'Watch',
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 16,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const Spacer(),
                            // Title & Buttons
                            Text(
                              'In Theaters ${movie.releaseDate}',
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 16),
                            ElevatedButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (context) => TicketSelectionScreen(
                                    movieTitle: movie.title, 
                                    releaseDate: movie.releaseDate,
                                  )),
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                padding: const EdgeInsets.symmetric(vertical: 16),
                                backgroundColor: const Color(0xFF61C3F2), // Light blue from design
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              child: const Text('Get Tickets', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
                            ),
                            const SizedBox(height: 10),
                            FutureBuilder<List<Video>>(
                              future: _movieVideos,
                              builder: (context, videoSnapshot) {
                                return OutlinedButton.icon(
                                  onPressed: () {
                                    if (videoSnapshot.hasData) {
                                      _playTrailer(videoSnapshot.data!);
                                    }
                                  },
                                  icon: const Icon(Icons.play_arrow, color: Colors.white),
                                  label: const Text('Watch Trailer', style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w600)),
                                  style: OutlinedButton.styleFrom(
                                    padding: const EdgeInsets.symmetric(vertical: 16),
                                    side: const BorderSide(color: Color(0xFF61C3F2), width: 1.5),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                  ),
                                );
                              },
                            ),
                            const SizedBox(height: 20),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                
                // Details Section below image
                Padding(
                  padding: const EdgeInsets.all(40.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Genres',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF202C43),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8.0,
                        runSpacing: 8.0,
                        children: List.generate(movie.genres.length, (index) {
                          final color = chipColors[index % chipColors.length];
                          return Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: color,
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: Text(
                              movie.genres[index],
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          );
                        }),
                      ),
                      const SizedBox(height: 30),
                      const Text(
                        'Overview',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF202C43),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        movie.overview,
                        style: const TextStyle(
                          fontSize: 12,
                          height: 1.8,
                          color: Color(0xFF8F8F8F),
                        ),
                      ),
                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
