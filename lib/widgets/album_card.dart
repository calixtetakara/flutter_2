// lib/widgets/album_card.dart

import 'package:flutter/material.dart';
import '../models/album.dart';

class AlbumCard extends StatelessWidget {
  final Album album;
  final VoidCallback onTap;

  const AlbumCard({
    super.key,
    required this.album,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Colors.deepPurple[100],
          child: const Icon(
            Icons.album,
            color: Colors.deepPurple,
          ),
        ),
        title: Text(
          album.title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('${album.artist} • ${album.year}'),
            Text(
              album.genre,
              style: TextStyle(
                fontSize: 12,
                color: Colors.deepPurple[400],
              ),
            ),
          ],
        ),
        trailing: Icon(
          album.isFavorite ? Icons.favorite : Icons.favorite_border,
          color: album.isFavorite ? Colors.red : Colors.grey,
        ),
        onTap: onTap,
      ),
    );
  }
}