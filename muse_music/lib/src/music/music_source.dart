import 'models.dart';

abstract interface class MusicSource {
  String get id;
  String get displayName;
  Future<MusicSearchResults> search(String query);
}

class LocalLibrarySource implements MusicSource {
  @override String get id=>'local';
  @override String get displayName=>'Local library';
  @override Future<MusicSearchResults> search(String query) async => const MusicSearchResults();
}

/// Adapter placeholder for a YouTube Music/InnerTube-based catalog.
/// Provider requests and stream resolution should be implemented independently
/// and reviewed for compliance with the provider's terms and applicable rights.
class YouTubeMusicSource implements MusicSource {
  @override String get id=>'youtube_music';
  @override String get displayName=>'YouTube Music';
  @override Future<MusicSearchResults> search(String query) async {
    if(query.trim().isEmpty) return const MusicSearchResults();
    throw UnimplementedError('Catalog adapter is the next implementation step.');
  }
}