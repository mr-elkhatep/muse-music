# Muse Music Source Engine

## Reference
Metrolist (GPL-3.0) is a reference for feature behavior and source integration. Muse Music is a Flutter implementation with an independently written UI and service layer. Before copying or adapting any GPL-covered source, review compatibility and preserve required notices.

## Source roadmap
- YouTube Music search/catalog adapter (songs, artists, albums, playlists)
- Stream resolver / playback adapter, subject to platform terms and rights
- Lyrics providers with attribution and fallback
- Local music library
- Source-independent normalized models

## Architecture
`lib/src/music/`
- `models.dart`: normalized result types
- `music_source.dart`: source interface
- `source_registry.dart`: source orchestration

The UI must never depend directly on a provider's response schema. Provider adapters map into the normalized model.
