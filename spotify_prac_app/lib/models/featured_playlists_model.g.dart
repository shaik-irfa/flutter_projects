// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'featured_playlists_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FeaturedPlaylistsResponse _$FeaturedPlaylistsResponseFromJson(
  Map<String, dynamic> json,
) => FeaturedPlaylistsResponse(
  message: json['message'] as String,
  playlists: Playlists.fromJson(json['playlists'] as Map<String, dynamic>),
);

Map<String, dynamic> _$FeaturedPlaylistsResponseToJson(
  FeaturedPlaylistsResponse instance,
) => <String, dynamic>{
  'message': instance.message,
  'playlists': instance.playlists,
};

Playlists _$PlaylistsFromJson(Map<String, dynamic> json) => Playlists(
  href: json['href'] as String,
  items: (json['items'] as List<dynamic>)
      .map((e) => PlaylistItem.fromJson(e as Map<String, dynamic>))
      .toList(),
  limit: (json['limit'] as num).toInt(),
  next: json['next'] as String?,
  offset: (json['offset'] as num).toInt(),
  previous: json['previous'] as String?,
  total: (json['total'] as num).toInt(),
);

Map<String, dynamic> _$PlaylistsToJson(Playlists instance) => <String, dynamic>{
  'href': instance.href,
  'items': instance.items,
  'limit': instance.limit,
  'next': instance.next,
  'offset': instance.offset,
  'previous': instance.previous,
  'total': instance.total,
};

PlaylistItem _$PlaylistItemFromJson(Map<String, dynamic> json) => PlaylistItem(
  collaborative: json['collaborative'] as bool,
  description: json['description'] as String,
  externalUrls: ExternalUrls.fromJson(
    json['external_urls'] as Map<String, dynamic>,
  ),
  id: json['id'] as String,
  images: (json['images'] as List<dynamic>)
      .map((e) => PlaylistImage.fromJson(e as Map<String, dynamic>))
      .toList(),
  name: json['name'] as String,
  owner: Owner.fromJson(json['owner'] as Map<String, dynamic>),
  tracks: Tracks.fromJson(json['tracks'] as Map<String, dynamic>),
);

Map<String, dynamic> _$PlaylistItemToJson(PlaylistItem instance) =>
    <String, dynamic>{
      'collaborative': instance.collaborative,
      'description': instance.description,
      'external_urls': instance.externalUrls,
      'id': instance.id,
      'images': instance.images,
      'name': instance.name,
      'owner': instance.owner,
      'tracks': instance.tracks,
    };

ExternalUrls _$ExternalUrlsFromJson(Map<String, dynamic> json) =>
    ExternalUrls(spotify: json['spotify'] as String);

Map<String, dynamic> _$ExternalUrlsToJson(ExternalUrls instance) =>
    <String, dynamic>{'spotify': instance.spotify};

PlaylistImage _$PlaylistImageFromJson(Map<String, dynamic> json) =>
    PlaylistImage(
      url: json['url'] as String,
      height: (json['height'] as num?)?.toInt(),
      width: (json['width'] as num?)?.toInt(),
    );

Map<String, dynamic> _$PlaylistImageToJson(PlaylistImage instance) =>
    <String, dynamic>{
      'url': instance.url,
      'height': instance.height,
      'width': instance.width,
    };

Owner _$OwnerFromJson(Map<String, dynamic> json) => Owner(
  id: json['id'] as String,
  href: json['href'] as String,
  type: json['type'] as String,
  uri: json['uri'] as String,
);

Map<String, dynamic> _$OwnerToJson(Owner instance) => <String, dynamic>{
  'id': instance.id,
  'href': instance.href,
  'type': instance.type,
  'uri': instance.uri,
};

Tracks _$TracksFromJson(Map<String, dynamic> json) =>
    Tracks(href: json['href'] as String, total: (json['total'] as num).toInt());

Map<String, dynamic> _$TracksToJson(Tracks instance) => <String, dynamic>{
  'href': instance.href,
  'total': instance.total,
};
