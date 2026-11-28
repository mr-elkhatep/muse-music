import 'package:flutter_test/flutter_test.dart';
import 'package:muse_music/src/music/music_source.dart';

void main() {
  group('YouTubeMusicSource', () {
    test('empty query returns empty results without API key', () async {
      final result = await YouTubeMusicSource().search('   ');
      expect(result.isEmpty, isTrue);
    });

    test('non-empty query requires an API key', () async {
      expect(
        () => YouTubeMusicSource().search('test song'),
        throwsA(isA<StateError>()),
      );
    });
  });
}
