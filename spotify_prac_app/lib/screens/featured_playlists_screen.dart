import 'package:flutter/material.dart';
import 'package:spotify_prac_app/models/featured_playlists_model.dart';
import 'package:spotify_prac_app/services/featured_playlists_service.dart';

class FeaturedPlaylistsScreen extends StatefulWidget {
  const FeaturedPlaylistsScreen({super.key});

  @override
  State<FeaturedPlaylistsScreen> createState() =>
      _FeaturedPlaylistsScreenState();
}

class _FeaturedPlaylistsScreenState extends State<FeaturedPlaylistsScreen> {
  bool isLoading = true;
  FeaturedPlaylistsResponse? playlistsModel;

  @override
  void initState() {
    super.initState();
    loadPlaylists();
  }

  Future<void> loadPlaylists() async {
    final response =
        await FeaturedPlaylistsService().fetchFeaturedPlaylists();
    setState(() {
      playlistsModel = response;
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text(
          "Featured Playlists",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),

      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : playlistsModel == null
              ? const Center(
                  child: Text(
                    "No playlists found",
                    style: TextStyle(fontSize: 18, color: Colors.white),
                  ),
                )
              : Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  child: GridView.builder(
                    itemCount: playlistsModel!.playlists.items.length,
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 0.8,
                      mainAxisSpacing: 12,
                      crossAxisSpacing: 12,
                    ),
                    itemBuilder: (context, index) {
                      final playlist = playlistsModel!.playlists.items[index];

                      return GestureDetector(
                        onTap: () {
                          // IN FUTURE: pass id to router
                          // context.go('/playlist/${playlist.id}');
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            color: const Color(0xff121212),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ClipRRect(
                                borderRadius: const BorderRadius.vertical(
                                  top: Radius.circular(12),
                                ),
                                child: Image.network(
                                  playlist.images[0].url,
                                  height: 130,
                                  width: double.infinity,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      playlist.name,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 15,
                                        color: Colors.white,
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      playlist.description,
                                      style: const TextStyle(
                                        fontSize: 12,
                                        color: Colors.grey,
                                      ),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
    );
  }
}
