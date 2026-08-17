// lib/models/album.dart

class Album {
  final String id;
  final String title;
  final String artist;
  final String year;
  final String genre;
  final String description;
  final List<String> tracks;
  final bool isFavorite;

  Album({
    required this.id,
    required this.title,
    required this.artist,
    required this.year,
    required this.genre,
    this.description = '',
    this.tracks = const [],
    this.isFavorite = false,
  });

  // Méthode pour copier un album avec modifications
  Album copyWith({
    String? id,
    String? title,
    String? artist,
    String? year,
    String? genre,
    String? description,
    List<String>? tracks,
    bool? isFavorite,
  }) {
    return Album(
      id: id ?? this.id,
      title: title ?? this.title,
      artist: artist ?? this.artist,
      year: year ?? this.year,
      genre: genre ?? this.genre,
      description: description ?? this.description,
      tracks: tracks ?? this.tracks,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }
}