import 'package:flutter/material.dart';
import '../models/playlist_model.dart';

class PlaylistCard extends StatelessWidget {
  final PlaylistModel playlist;

  const PlaylistCard({super.key, required this.playlist});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        children: [
          Image.network(playlist.imageUrl, height: 100, width: 100),
          Text(playlist.name),
          Text(playlist.description),
        ],
      ),
    );
  }
}