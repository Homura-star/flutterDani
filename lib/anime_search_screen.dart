import 'package:flutter/material.dart';

import 'provider/anime_api_provider.dart';
import 'model/anime.dart';
import 'anime_detail_screen.dart';

class AnimeSearchScreen extends StatefulWidget {
  const AnimeSearchScreen({Key? key}) : super(key: key);

  @override
  _AnimeSearchScreenState createState() => _AnimeSearchScreenState();
}

class _AnimeSearchScreenState extends State<AnimeSearchScreen> {
  final AnimeApiProvider apiProvider = AnimeApiProvider();
  List<Anime> searchResults = [];
  bool isLoading = false;
  String errorMessage = '';

  void performSearch(String query) async {
    if (query.isEmpty) return;
    setState(() {
      isLoading = true;
      errorMessage = '';
    });
    try {
      var response = await apiProvider.searchAnime(query);
      setState(() {
        searchResults = response.data;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        errorMessage = 'Terjadi kesalahan atau anime tidak ditemukan.';
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: TextField(
          autofocus: true,
          decoration: const InputDecoration(
            hintText: "Cari anime favorit...",
            border: InputBorder.none,
          ),
          onSubmitted: performSearch,
        ),
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : errorMessage.isNotEmpty
              ? Center(child: Text(errorMessage))
              : searchResults.isEmpty
                  ? const Center(child: Text("Ketik lalu tekan enter/search pada keyboard"))
                  : ListView.builder(
                      itemCount: searchResults.length,
                      itemBuilder: (context, index) {
                        var anime = searchResults[index];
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
                    ),
    );
  }
}
