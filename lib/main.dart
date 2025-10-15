import 'package:flutter/material.dart';

void main() {
  runApp(MovieApp());
}

class MovieApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Movie Listing App',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: MovieListPage(),
    );
  }
}

class MovieListPage extends StatelessWidget {
  final List<Map<String, String>> movies = [
    {'title': 'Inception', 'genre': 'Sci-Fi'},
    {'title': 'Frozen II', 'genre': 'Animation'},
    {'title': 'The Dark Knight', 'genre': 'Action'},
    {'title': 'Titanic', 'genre': 'Romance'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Movie Listing App'), centerTitle: true),
      body: ListView.builder(
        itemCount: movies.length,
        itemBuilder: (context, index) {
          final movie = movies[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            child: ListTile(
              leading: const Icon(Icons.movie, color: Colors.blue),
              title: Text(
                movie['title']!,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(movie['genre']!),
              trailing: ElevatedButton(
                onPressed: () {
                  // Show first SnackBar when tapped
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        "You're watching ${movie['title']} – ${movie['genre']}.",
                      ),
                      duration: const Duration(seconds: 2),
                    ),
                  );

                  // Show second SnackBar after a short delay
                  Future.delayed(const Duration(seconds: 2), () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text("Playing ${movie['title']} now!"),
                        duration: const Duration(seconds: 2),
                      ),
                    );
                  });
                },
                child: const Text('Play'),
              ),
            ),
          );
        },
      ),
    );
  }
}
