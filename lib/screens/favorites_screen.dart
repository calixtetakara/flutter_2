// lib/screens/favorites_screen.dart

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../models/album.dart';
import '../data/sample_data.dart';
import '../widgets/album_card.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // ⭐ Récupérer les albums
    final albums = SampleData.getAlbums();
    
    // ⭐ Filtrer les favoris
    final favorites = albums.where((album) => album.isFavorite).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('❤️ Favoris'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/'),
        ),
      ),
      body: favorites.isEmpty
          ? _buildEmptyState(context)
          : _buildFavoritesList(favorites, context),
    );
  }

  // ⭐ État vide (pas de favoris)
  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.favorite_border,
            size: 64,
            color: Colors.grey[400],
          ),
          const SizedBox(height: 16),
          Text(
            'Aucun favori',
            style: TextStyle(
              fontSize: 18,
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Ajoutez vos albums préférés',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[400],
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: () => context.go('/'),
            icon: const Icon(Icons.home),
            label: const Text('Retour à l\'accueil'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.deepPurple,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(
                horizontal: 24,
                vertical: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ⭐ Liste des favoris
  Widget _buildFavoritesList(List<Album> favorites, BuildContext context) {
    return Column(
      children: [
        // En-tête avec compteur
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          color: Colors.deepPurple[50],
          child: Text(
            '${favorites.length} album${favorites.length > 1 ? 's' : ''} favori${favorites.length > 1 ? 's' : ''}',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.deepPurple[700],
            ),
            textAlign: TextAlign.center,
          ),
        ),
        // Liste des favoris
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: favorites.length,
            itemBuilder: (context, index) {
              final album = favorites[index];
              return AlbumCard(
                album: album,
                onTap: () => context.go('/detail/${album.id}'),
              );
            },
          ),
        ),
      ],
    );
  }
}