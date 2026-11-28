import 'music_source.dart';

class SourceRegistry {
  SourceRegistry({List<MusicSource>? sources}) : sources = sources ?? [YouTubeMusicSource(), LocalLibrarySource()];
  final List<MusicSource> sources;
  MusicSource? byId(String id) { for(final source in sources){if(source.id==id)return source;} return null; }
}