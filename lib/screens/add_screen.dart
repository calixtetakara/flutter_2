// lib/screens/add_screen.dart

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../models/album.dart';
import '../widgets/custom_button.dart';  // ⭐ IMPORT

class AddScreen extends StatefulWidget {
  const AddScreen({super.key});

  @override
  State<AddScreen> createState() => _AddScreenState();
}

class _AddScreenState extends State<AddScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _artistController = TextEditingController();
  final TextEditingController _yearController = TextEditingController();
  final TextEditingController _genreController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _tracksController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _titleController.dispose();
    _artistController.dispose();
    _yearController.dispose();
    _genreController.dispose();
    _descriptionController.dispose();
    _tracksController.dispose();
    super.dispose();
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isLoading = true;
      });

      Future.delayed(const Duration(seconds: 2), () {
        final newAlbum = Album(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          title: _titleController.text,
          artist: _artistController.text,
          year: _yearController.text,
          genre: _genreController.text,
          description: _descriptionController.text,
          tracks: _tracksController.text.split(',').map((e) => e.trim()).toList(),
          isFavorite: false,
        );

        setState(() {
          _isLoading = false;
        });

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('✅ Album ajouté avec succès !'),
            backgroundColor: Colors.green,
          ),
        );

        context.pop(newAlbum);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ajouter un album'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => context.pop(),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.help_outline),
            onPressed: () => _showHelpDialog(context),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildHeader(),
              const SizedBox(height: 24),
              _buildTitleField(),
              const SizedBox(height: 16),
              _buildArtistField(),
              const SizedBox(height: 16),
              _buildYearField(),
              const SizedBox(height: 16),
              _buildGenreField(),
              const SizedBox(height: 16),
              _buildDescriptionField(),
              const SizedBox(height: 16),
              _buildTracksField(),
              const SizedBox(height: 24),
              _buildActionButtons(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Center(
      child: Column(
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: Colors.deepPurple[50],
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.add_photo_alternate,
              size: 40,
              color: Colors.deepPurple[300],
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Nouvel Album',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.deepPurple,
            ),
          ),
          const Text(
            'Remplissez les informations ci-dessous',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTitleField() {
    return TextFormField(
      controller: _titleController,
      decoration: InputDecoration(
        labelText: 'Titre de l\'album *',
        hintText: 'Ex: Thriller',
        prefixIcon: const Icon(Icons.album, color: Colors.deepPurple),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        filled: true,
        fillColor: Colors.grey[50],
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return '⚠️ Le titre est obligatoire';
        }
        if (value.length < 2) {
          return '⚠️ Le titre doit contenir au moins 2 caractères';
        }
        return null;
      },
    );
  }

  Widget _buildArtistField() {
    return TextFormField(
      controller: _artistController,
      decoration: InputDecoration(
        labelText: 'Artiste *',
        hintText: 'Ex: Michael Jackson',
        prefixIcon: const Icon(Icons.person, color: Colors.deepPurple),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        filled: true,
        fillColor: Colors.grey[50],
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return '⚠️ Le nom de l\'artiste est obligatoire';
        }
        return null;
      },
    );
  }

  Widget _buildYearField() {
    return TextFormField(
      controller: _yearController,
      decoration: InputDecoration(
        labelText: 'Année de sortie',
        hintText: 'Ex: 1982',
        prefixIcon: const Icon(Icons.calendar_today, color: Colors.deepPurple),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        filled: true,
        fillColor: Colors.grey[50],
        helperText: 'Format: 1900-2026',
      ),
      keyboardType: TextInputType.number,
      validator: (value) {
        if (value != null && value.isNotEmpty) {
          if (int.tryParse(value) == null) {
            return '⚠️ Veuillez entrer une année valide';
          }
          final year = int.parse(value);
          if (year < 1900 || year > 2026) {
            return '⚠️ Année invalide (1900-2026)';
          }
        }
        return null;
      },
    );
  }

  Widget _buildGenreField() {
    return TextFormField(
      controller: _genreController,
      decoration: InputDecoration(
        labelText: 'Genre musical',
        hintText: 'Ex: Pop, Rock, Jazz...',
        prefixIcon: const Icon(Icons.music_note, color: Colors.deepPurple),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        filled: true,
        fillColor: Colors.grey[50],
      ),
    );
  }

  Widget _buildDescriptionField() {
    return TextFormField(
      controller: _descriptionController,
      decoration: InputDecoration(
        labelText: 'Description',
        hintText: 'Décrivez brièvement l\'album...',
        prefixIcon: const Icon(Icons.description, color: Colors.deepPurple),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        filled: true,
        fillColor: Colors.grey[50],
      ),
      maxLines: 3,
    );
  }

  Widget _buildTracksField() {
    return TextFormField(
      controller: _tracksController,
      decoration: InputDecoration(
        labelText: 'Pistes (séparées par des virgules)',
        hintText: 'Ex: Song 1, Song 2, Song 3',
        prefixIcon: const Icon(Icons.playlist_play, color: Colors.deepPurple),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        filled: true,
        fillColor: Colors.grey[50],
        helperText: 'Séparez chaque piste par une virgule',
      ),
    );
  }

  Widget _buildActionButtons() {
    return Column(
      children: [
        CustomButton(
          text: 'Ajouter l\'album',
          icon: Icons.save,
          isLoading: _isLoading,
          onPressed: _submitForm,
        ),
        const SizedBox(height: 12),
        CustomButton(
          text: 'Annuler',
          isOutlined: true,
          onPressed: _isLoading ? () {} : () => context.pop(),
        ),
      ],
    );
  }

  void _showHelpDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('💡 Aide'),
          content: const Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('📝 Les champs avec * sont obligatoires'),
              SizedBox(height: 8),
              Text('🎵 Séparez les pistes par des virgules'),
              SizedBox(height: 8),
              Text('📅 L\'année doit être entre 1900 et 2026'),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }
}