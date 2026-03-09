import 'package:flutter/material.dart';
import '../models/featured_playlists_model.dart';
import '../services/featured_playlists_service.dart';

class FeaturedPlaylistsProvider extends ChangeNotifier {
  final FeaturedPlaylistsService _service = FeaturedPlaylistsService();
  FeaturedPlaylistsResponse? playlistsResponse;
  bool isLoading = false;

  Future<void> loadFeaturedPlaylists() async {
    isLoading = true;
    notifyListeners();

    playlistsResponse = await _service.fetchFeaturedPlaylists();

    isLoading = false;
    notifyListeners();
  }
}
