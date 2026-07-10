import 'package:flutter/material.dart';

import '../models/movie.dart';
import '../services/api_service.dart';
import '../widgets/movie_card.dart';
import 'history.dart';

class MoviesScreen extends StatefulWidget {
  const MoviesScreen({super.key});

  @override
  State<MoviesScreen> createState() => _MoviesScreenState();
}

class _MoviesScreenState extends State<MoviesScreen> {
  late Future<List<Movie>> futureMovie;

  @override
  void initState() {
    super.initState();
    futureMovie = ApiService.getMovies();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Movies"),
        centerTitle: true,
      ),
      body: FutureBuilder<List<Movie>>(
        future: futureMovie,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return const Center(
              child: Text("Terjadi Kesalahan"),
            );
          }

          final movies = snapshot.data!;

          return ListView.builder(
              itemCount: movies.length,
              itemBuilder: (context, index) {
                final movie = movies[index];

                return MovieCard(
                  movie: movie,
                  onTap: () {
                    HistoryScreen.history.add(movie);

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text("${movie.title} berhasil ditambahkan"),
                      ),
                    );
                  },
                );
              });
        },
      ),
    );
  }
}
