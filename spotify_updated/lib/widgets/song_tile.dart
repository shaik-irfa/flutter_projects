import 'package:flutter/material.dart';
import '../models/song_model.dart';
import '../utils/helpers.dart';

class SongTile extends StatelessWidget {
  final SongModel song;

  const SongTile({super.key, required this.song});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(song.name),
      subtitle: Text('${song.artist} - ${song.album}'),
      trailing: Text(Helpers.formatDuration(song.durationMs)),
    );
  }
}