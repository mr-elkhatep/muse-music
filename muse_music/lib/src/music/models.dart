enum MusicItemType { song, artist, album, playlist }

class MusicItem {
  final String id;
  final String title;
  final String subtitle;
  final String? artworkUrl;
  final MusicItemType type;
  final String source;
  const MusicItem({required this.id,required this.title,required this.subtitle,required this.type,required this.source,this.artworkUrl});
}

class MusicSearchResults {
  final List<MusicItem> songs, artists, albums, playlists;
  const MusicSearchResults({this.songs=const [],this.artists=const [],this.albums=const [],this.playlists=const []});
  bool get isEmpty=>songs.isEmpty&&artists.isEmpty&&albums.isEmpty&&playlists.isEmpty;
}