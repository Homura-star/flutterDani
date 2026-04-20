import 'package:flutter/material.dart';

import 'provider/anime_api_provider.dart';
import 'model/anime.dart';
import 'anime_detail_screen.dart';
import 'anime_search_screen.dart';

class AnimeListScreen extends StatefulWidget {
  const AnimeListScreen({Key? key}) : super(key: key);

  @override
  _AnimeListScreenState createState() => _AnimeListScreenState();
}

class _AnimeListScreenState extends State<AnimeListScreen> {
  final AnimeApiProvider apiProvider = AnimeApiProvider();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Top Anime Explorer"),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const AnimeSearchScreen()),
              );
            },
          )
        ],
      ),
      body: FutureBuilder<AnimeResponse>(
        future: apiProvider.getPopularAnime(),
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            return ListView.builder(
              itemCount: snapshot.data!.data.length,
              itemBuilder: (context, index) {
                var anime = snapshot.data!.data[index];
                return ListTile(
                  contentPadding: const EdgeInsets.all(8),
                  leading: Image.network(
                    anime.imageUrl,
                    width: 60,
                    height: 90,
                    fit: BoxFit.cover,
                    headers: const {"User-Agent": "Mozilla/5.0"},
                    errorBuilder: (context, error, stackTrace) => const Icon(Icons.error),
                  ),
                  title: Text(anime.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text("Tahun Rilis: ${anime.releaseYear}"),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => AnimeDetailScreen(anime: anime),
                      ),
                    );
                  },
                );
              },
            );
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          return const Center(child: CircularProgressIndicator());
        },
      ),
    );
  }
}
