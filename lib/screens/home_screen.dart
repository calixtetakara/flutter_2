// lib/screens/home_screen.dart

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../data/sample_data.dart';
import '../models/album.dart';
import '../widgets/album_card.dart';
import '../widgets/custom_search_bar.dart';  // ⭐ NOUVEAU NOM
import 'detail_screen.dart';
import 'add_screen.dart';
import 'settings_screen.dart';
import 'favorites_screen.dart';

class HomeScreen extends StatefulWidget {
  final VoidCallback onToggleTheme;
  final bool isDarkMode;

  const HomeScreen({
    super.key,
    required this.onToggleTheme,
    required this.isDarkMode,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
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

  void filterAlbums(String query) {
    setState(() {
      searchQuery = query;
      currentFilter = 'Tous';
      _applyFilters();
    });
  }

  void filterByGenre(String genre) {
    setState(() {
      currentFilter = genre;
      searchQuery = '';
      _applyFilters();
    });
  }

  void _applyFilters() {
    var result = albums;
    
    if (searchQuery.isNotEmpty) {
      result = result.where((album) {
        return album.title.toLowerCase().contains(searchQuery.toLowerCase()) ||
               album.artist.toLowerCase().contains(searchQuery.toLowerCase());
      }).toList();
    }
    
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
          IconButton(
            icon: const Icon(Icons.favorite),
            onPressed: () => context.go('/favorites'),
            tooltip: 'Voir les favoris',
          ),
          IconButton(
            icon: Icon(
              widget.isDarkMode ? Icons.light_mode : Icons.dark_mode,
              color: Colors.white,
            ),
            onPressed: widget.onToggleTheme,
            tooltip: widget.isDarkMode ? 'Mode clair' : 'Mode sombre',
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () => context.go('/settings'),
            tooltip: 'Paramètres',
          ),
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
          // ⭐ UTILISATION DE CUSTOM_SEARCH_BAR ⭐
          CustomSearchBar(
            hintText: 'Rechercher un album ou artiste...',
            hasText: searchQuery.isNotEmpty,
            onChanged: (value) {
              searchQuery = value;
              _applyFilters();
              setState(() {});
            },
            onClear: () {
              searchQuery = '';
              _applyFilters();
              setState(() {});
            },
          ),
          _buildGenreFilters(),
          Expanded(
            child: filteredAlbums.isEmpty
                ? _buildEmptyState()
                : _buildAlbumList(),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final result = await context.push('/add');
          
          if (result != null && result is Album) {
            setState(() {
              albums.add(result);
              _applyFilters();
            });
            
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('🎵 ${result.title} a été ajouté !'),
                backgroundColor: Colors.green,
              ),
            );
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }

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

  Widget _buildAlbumList() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: filteredAlbums.length,
      itemBuilder: (context, index) {
        final album = filteredAlbums[index];
        return AlbumCard(
          album: album,
          onTap: () {
            context.go('/detail/${album.id}');
          },
        );
      },
    );
  }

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