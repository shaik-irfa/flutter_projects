import 'package:json_annotation/json_annotation.dart';

part 'featured_playlists_model.g.dart';

@JsonSerializable()
class FeaturedPlaylistsResponse {
  final String message;
  final Playlists playlists;

  FeaturedPlaylistsResponse({
    required this.message,
    required this.playlists,
  });

  factory FeaturedPlaylistsResponse.fromJson(Map<String, dynamic> json)
      => _$FeaturedPlaylistsResponseFromJson(json);

  Map<String, dynamic> toJson() => _$FeaturedPlaylistsResponseToJson(this);
}

@JsonSerializable()
class Playlists {
  final String href;
  final List<PlaylistItem> items;
  final int limit;
  final String? next;
  final int offset;
  final String? previous;
  final int total;

  Playlists({
    required this.href,
    required this.items,
    required this.limit,
    required this.next,
    required this.offset,
    required this.previous,
    required this.total,
  });

  factory Playlists.fromJson(Map<String, dynamic> json)
      => _$PlaylistsFromJson(json);

  Map<String, dynamic> toJson() => _$PlaylistsToJson(this);
}

@JsonSerializable()
class PlaylistItem {
  final bool collaborative;
  final String description;
  @JsonKey(name: 'external_urls')
  final ExternalUrls externalUrls;
  final String id;
  final List<PlaylistImage> images;
  final String name;
  final Owner owner;
  final Tracks tracks;

  PlaylistItem({
    required this.collaborative,
    required this.description,
    required this.externalUrls,
    required this.id,
    required this.images,
    required this.name,
    required this.owner,
    required this.tracks,
  });

  factory PlaylistItem.fromJson(Map<String, dynamic> json)
      => _$PlaylistItemFromJson(json);

  Map<String, dynamic> toJson() => _$PlaylistItemToJson(this);
}

@JsonSerializable()
class ExternalUrls {
  final String spotify;

  ExternalUrls({required this.spotify});

  factory ExternalUrls.fromJson(Map<String, dynamic> json)
      => _$ExternalUrlsFromJson(json);

  Map<String, dynamic> toJson() => _$ExternalUrlsToJson(this);
}

@JsonSerializable()
class PlaylistImage {
  final String url;
  final int? height;
  final int? width;

  PlaylistImage({
    required this.url,
    required this.height,
    required this.width,
  });

  factory PlaylistImage.fromJson(Map<String, dynamic> json)
      => _$PlaylistImageFromJson(json);

  Map<String, dynamic> toJson() => _$PlaylistImageToJson(this);
}

@JsonSerializable()
class Owner {
  final String id;
  final String href;
  final String type;
  final String uri;

  Owner({
    required this.id,
    required this.href,
    required this.type,
    required this.uri,
  });

  factory Owner.fromJson(Map<String, dynamic> json)
      => _$OwnerFromJson(json);

  Map<String, dynamic> toJson() => _$OwnerToJson(this);
}

@JsonSerializable()
class Tracks {
  final String href;
  final int total;

  Tracks({
    required this.href,
    required this.total,
  });

  factory Tracks.fromJson(Map<String, dynamic> json)
      => _$TracksFromJson(json);

  Map<String, dynamic> toJson() => _$TracksToJson(this);
}
