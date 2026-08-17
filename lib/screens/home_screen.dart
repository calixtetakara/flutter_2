// lib/screens/home_screen.dart

import 'package:flutter/material.dart';
import '../data/sample_data.dart';
import '../models/album.dart';
import 'detail_screen.dart';
import 'add_screen.dart'; // ⭐ IMPORT POUR L'AJOUT

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Variables d'état
  List<Album> albums = [];
  List<Album> filteredAlbums = [];
  String searchQuery = '';
  String currentFilter = 'Tous';

  @override
  void initState() {
    super.initState();
    albums = SampleData.getAlbums();
    filteredAlbums = albums;
  }

  // Fonction de filtrage par recherche
  void filterAlbums(String query) {
    setState(() {
      searchQuery = query;
      currentFilter = 'Tous';
      _applyFilters();
    });
  }

  // Fonction de filtrage par genre
  void filterByGenre(String genre) {
    setState(() {
      currentFilter = genre;
      searchQuery = '';
      _applyFilters();
    });
  }

  // Application des filtres (recherche + genre)
  void _applyFilters() {
    var result = albums;
    
    // Filtrer par recherche
    if (searchQuery.isNotEmpty) {
      result = result.where((album) {
        return album.title.toLowerCase().contains(searchQuery.toLowerCase()) ||
               album.artist.toLowerCase().contains(searchQuery.toLowerCase());
      }).toList();
    }
    
    // Filtrer par genre
    if (currentFilter != 'Tous') {
      result = result.where((album) => album.genre == currentFilter).toList();
    }
    
    filteredAlbums = result;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('🎵 Mes Albums'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Center(
              child: Text(
                '${filteredAlbums.length} / ${albums.length}',
                style: const TextStyle(fontSize: 14),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          _buildSearchBar(),
          _buildGenreFilters(),
          Expanded(
            child: filteredAlbums.isEmpty
                ? _buildEmptyState()
                : _buildAlbumList(),
          ),
        ],
      ),
      // ⭐ FLOATING ACTION BUTTON MODIFIÉ POUR L'AJOUT ⭐
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          // Navigation vers l'écran d'ajout
          final result = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const AddScreen(),
            ),
          );
          
          // Si un album a été ajouté
          if (result != null && result is Album) {
            setState(() {
              albums.add(result);
              _applyFilters();
            });
            
            // Message de confirmation
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('🎵 ${result.title} a été ajouté !'),
                backgroundColor: Colors.green,
                duration: const Duration(seconds: 2),
              ),
            );
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  // BARRE DE RECHERCHE
  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.grey[100],
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey[300]!),
        ),
        child: TextField(
          decoration: InputDecoration(
            hintText: 'Rechercher un album ou artiste...',
            prefixIcon: const Icon(Icons.search, color: Colors.deepPurple),
            suffixIcon: searchQuery.isNotEmpty
                ? IconButton(
                    icon: const Icon(Icons.clear, color: Colors.grey),
                    onPressed: () {
                      searchQuery = '';
                      _applyFilters();
                      setState(() {});
                    },
                  )
                : null,
            border: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(vertical: 16),
          ),
          onChanged: (value) {
            searchQuery = value;
            _applyFilters();
            setState(() {});
          },
        ),
      ),
    );
  }

  // FILTRES PAR GENRE
  Widget _buildGenreFilters() {
    final genres = albums.map((album) => album.genre).toSet().toList();
    genres.sort();
    
    return SizedBox(
      height: 40,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        itemCount: genres.length + 1,
        itemBuilder: (context, index) {
          if (index == 0) {
            return _buildFilterChip('Tous', 'Tous');
          } else {
            final genre = genres[index - 1];
            return _buildFilterChip(genre, genre);
          }
        },
      ),
    );
  }

  // UN FILTRE (CHIP)
  Widget _buildFilterChip(String label, String genre) {
    final isSelected = currentFilter == genre;
    
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4.0),
      child: FilterChip(
        label: Text(label),
        selected: isSelected,
        onSelected: (selected) {
          if (selected) {
            filterByGenre(genre);
          }
        },
        backgroundColor: Colors.grey[100],
        selectedColor: Colors.deepPurple[100],
        labelStyle: TextStyle(
          color: isSelected ? Colors.deepPurple : Colors.grey[600],
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        ),
      ),
    );
  }

  // LISTE DES ALBUMS
  Widget _buildAlbumList() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: filteredAlbums.length,
      itemBuilder: (context, index) {
        final album = filteredAlbums[index];
        return _buildAlbumCard(album);
      },
    );
  }

  // CARTE D'UN ALBUM
  Widget _buildAlbumCard(Album album) {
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
        onTap: () {
          // Navigation vers l'écran de détail
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DetailScreen(album: album),
            ),
          );
        },
      ),
    );
  }

  // ÉTAT VIDE (AUCUN RÉSULTAT)
  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.search_off,
            size: 64,
            color: Colors.grey[400],
          ),
          const SizedBox(height: 16),
          Text(
            'Aucun album trouvé',
            style: TextStyle(
              fontSize: 18,
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Essayez une autre recherche ou filtre',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[400],
            ),
          ),
        ],
      ),
    );
  }
}