import 'dart:convert';
import 'package:http/http.dart' as http;
import 'models.dart';

abstract interface class MusicSource { String get id; String get displayName; Future<MusicSearchResults> search(String query); }

class LocalLibrarySource implements MusicSource {
 @override String get id=>'local'; @override String get displayName=>'Local library';
 @override Future<MusicSearchResults> search(String query) async=>const MusicSearchResults();
}

/// YouTube catalog search through the official YouTube Data API v3.
/// API key must be provided by the user; this adapter does not resolve media streams.
class YouTubeMusicSource implements MusicSource {
 YouTubeMusicSource({this.apiKey = ''}); final String apiKey;
 @override String get id=>'youtube_music'; @override String get displayName=>'YouTube';
 @override Future<MusicSearchResults> search(String query) async {
  if(query.trim().isEmpty)return const MusicSearchResults();
  if(apiKey.trim().isEmpty)throw StateError('YouTube API key is not configured.');
  final uri=Uri.https('www.googleapis.com','/youtube/v3/search',{'part':'snippet','type':'video','videoCategoryId':'10','maxResults':'20','q':query,'key':apiKey});
  final response=await http.get(uri).timeout(const Duration(seconds:15));
  if(response.statusCode!=200){final body=jsonDecode(response.body) as Map<String,dynamic>?;final message=body?['error']?['message']??'Unknown error';throw Exception('YouTube API error ${response.statusCode}: $message');}
  final json=jsonDecode(response.body) as Map<String,dynamic>;
  final items=(json['items'] as List? ?? []).where((e)=>e is Map && (e['id'] as Map?)?['videoId'] is String).map((e){final m=e as Map<String,dynamic>;final snippet=m['snippet'] as Map<String,dynamic>;final id=(m['id'] as Map<String,dynamic>)['videoId'] as String; final thumbs=snippet['thumbnails'] as Map<String,dynamic>?; final artwork=(thumbs?['high']??thumbs?['medium']??thumbs?['default']) as Map<String,dynamic>?;return MusicItem(id:id,title:snippet['title'] as String? ?? 'Untitled',subtitle:snippet['channelTitle'] as String? ?? '',type:MusicItemType.song,source:'youtube',artworkUrl:artwork?['url'] as String?);}).toList();
  return MusicSearchResults(songs:items);
 }
}
