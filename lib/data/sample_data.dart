// lib/data/sample_data.dart

import '../models/album.dart';

class SampleData {
  static List<Album> getAlbums() {
    return [
      Album(
        id: '1',
        title: 'Thriller',
        artist: 'Michael Jackson',
        year: '1982',
        genre: 'Pop',
        description: 'L\'album le plus vendu de tous les temps',
        tracks: ['Wanna Be Startin\' Somethin\'', 'Thriller', 'Beat It', 'Billie Jean'],
        isFavorite: true,
      ),
      Album(
        id: '2',
        title: 'The Dark Side of the Moon',
        artist: 'Pink Floyd',
        year: '1973',
        genre: 'Rock',
        description: 'Un chef-d\'œuvre du rock progressif',
        tracks: ['Speak to Me', 'Breathe', 'Time', 'Money', 'Us and Them'],
        isFavorite: false,
      ),
      Album(
        id: '3',
        title: 'Abbey Road',
        artist: 'The Beatles',
        year: '1969',
        genre: 'Rock',
        description: 'Le dernier album studio des Beatles',
        tracks: ['Come Together', 'Something', 'Here Comes the Sun', 'Abbey Road Medley'],
        isFavorite: false,
      ),
      Album(
        id: '4',
        title: 'Back in Black',
        artist: 'AC/DC',
        year: '1980',
        genre: 'Hard Rock',
        description: 'L\'album le plus vendu du groupe',
        tracks: ['Hells Bells', 'Shoot to Thrill', 'Back in Black', 'You Shook Me All Night Long'],
        isFavorite: true,
      ),
      Album(
        id: '5',
        title: 'Rumours',
        artist: 'Fleetwood Mac',
        year: '1977',
        genre: 'Rock',
        description: 'Un des meilleurs albums de tous les temps',
        tracks: ['Go Your Own Way', 'Dreams', 'Don\'t Stop', 'The Chain'],
        isFavorite: false,
      ),
    ];
  }
}