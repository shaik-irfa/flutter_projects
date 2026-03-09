import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/featured_playlists_model.dart';

class FeaturedPlaylistsService {
  static const String apiUrl =
      "https://apis2.ccbp.in/spotify-clone/featured-playlists";

  Future<FeaturedPlaylistsResponse?> fetchFeaturedPlaylists() async {
    try {
      final response = await http.get(Uri.parse(apiUrl));

      if (response.statusCode == 200) {
        final jsonData = jsonDecode(response.body);
        return FeaturedPlaylistsResponse.fromJson(jsonData);
      }
    } catch (e) {
      print("API Error: $e");
    }
    return null;
  }
}
