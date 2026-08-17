// lib/screens/add_screen.dart

import 'package:flutter/material.dart';
import '../models/album.dart';

class AddScreen extends StatefulWidget {
  const AddScreen({super.key});

  @override
  State<AddScreen> createState() => _AddScreenState();
}

class _AddScreenState extends State<AddScreen> {
  // 1. Clé pour le formulaire (permet de valider)
  final _formKey = GlobalKey<FormState>();
  
  // 2. Contrôleurs pour chaque champ
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _artistController = TextEditingController();
  final TextEditingController _yearController = TextEditingController();
  final TextEditingController _genreController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _tracksController = TextEditingController();
  
  // 3. État pour le chargement
  bool _isLoading = false;

  @override
  void dispose() {
    // Nettoyer les contrôleurs (libérer la mémoire)
    _titleController.dispose();
    _artistController.dispose();
    _yearController.dispose();
    _genreController.dispose();
    _descriptionController.dispose();
    _tracksController.dispose();
    super.dispose();
  }

  // 4. Fonction de validation et soumission
  void _submitForm() {
    // Vérifier si le formulaire est valide
    if (_formKey.currentState!.validate()) {
      // Activer le chargement
      setState(() {
        _isLoading = true;
      });

      // Simuler un délai (comme si on envoyait à une base de données)
      Future.delayed(const Duration(seconds: 2), () {
        // Créer le nouvel album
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

        // Désactiver le chargement
        setState(() {
          _isLoading = false;
        });

        // Afficher un message de succès
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('✅ Album ajouté avec succès !'),
            backgroundColor: Colors.green,
            duration: Duration(seconds: 2),
          ),
        );

        // Retourner à l'accueil avec le nouvel album
        Navigator.pop(context, newAlbum);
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
        actions: [
          // Bouton d'aide
          IconButton(
            icon: const Icon(Icons.help_outline),
            onPressed: () {
              _showHelpDialog(context);
            },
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
              // En-tête
              _buildHeader(),
              
              const SizedBox(height: 24),
              
              // Champs du formulaire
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
              
              // Boutons d'action
              _buildActionButtons(),
            ],
          ),
        ),
      ),
    );
  }

  // 5. En-tête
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

  // 6. Champ Titre (obligatoire)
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

  // 7. Champ Artiste (obligatoire)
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

  // 8. Champ Année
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

  // 9. Champ Genre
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
      validator: (value) {
        if (value != null && value.isNotEmpty && value.length < 2) {
          return '⚠️ Le genre doit contenir au moins 2 caractères';
        }
        return null;
      },
    );
  }

  // 10. Champ Description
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

  // 11. Champ Pistes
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

  // 12. Boutons d'action
  Widget _buildActionButtons() {
    return Column(
      children: [
        // Bouton Ajouter
        SizedBox(
          width: double.infinity,
          height: 54,
          child: ElevatedButton(
            onPressed: _isLoading ? null : _submitForm,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.deepPurple,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: _isLoading
                ? const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(width: 12),
                      Text('Ajout en cours...'),
                    ],
                  )
                : const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.save),
                      SizedBox(width: 8),
                      Text(
                        'Ajouter l\'album',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
          ),
        ),
        const SizedBox(height: 12),
        
        // Bouton Annuler
        SizedBox(
          width: double.infinity,
          height: 50,
          child: OutlinedButton(
            onPressed: _isLoading ? null : () => Navigator.pop(context),
            style: OutlinedButton.styleFrom(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text('Annuler'),
          ),
        ),
      ],
    );
  }

  // 13. Dialogue d'aide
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