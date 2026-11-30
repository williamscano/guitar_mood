import 'package:flutter/material.dart';
import 'package:guitar_mood/data/mock_songs.dart';
import 'package:guitar_mood/data/navigation_manager.dart';
import 'package:guitar_mood/models/song.dart';
import 'package:guitar_mood/screens/song_detail_screen.dart';
import 'package:guitar_mood/styles/app_styles.dart';
import 'package:guitar_mood/widgets/app_header.dart';
import 'package:guitar_mood/widgets/song_card.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  final TextEditingController _searchController = TextEditingController();
  List<Song> _filteredSongs = mockSongs;
  Mood? _selectedMood;

  @override
  void initState() {
    super.initState();
    // Escuchamos los cambios en el texto de búsqueda
    searchQuery.addListener(_onSearchQueryChanged);
  }

  // Si el texto cambia, lo ponemos en el buscador y filtramos
  void _onSearchQueryChanged() {
    if (searchQuery.value.isNotEmpty) {
      _searchController.text = searchQuery.value;
      _filterSongs();
    }
  }

  @override
  void dispose() {
    // Muy importante: Quitar el listener cuando la pantalla se destruye
    searchQuery.removeListener(_onSearchQueryChanged);
    _searchController.dispose();
    super.dispose();
  }

  // Función que filtra las canciones
  void _filterSongs() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      _filteredSongs = mockSongs.where((song) {
        final matchesText =
            song.title.toLowerCase().contains(query) ||
            song.artist.toLowerCase().contains(query);
        final matchesMood = _selectedMood == null || song.mood == _selectedMood;
        return matchesText && matchesMood;
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppStyles.background,
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //1 . Header integrado
            Padding(
              padding: AppStyles.screenPadding,
              child: const AppHeader(sectionTitle: 'EXPLORAR'),
            ),

            // 2. Buscador
            Padding(
              padding: AppStyles.screenPadding,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: AppStyles.surface,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: TextField(
                  controller: _searchController,
                  onChanged: (value) => _filterSongs(),
                  style: const TextStyle(color: Colors.white),
                  decoration: const InputDecoration(
                    icon: Icon(Icons.search, color: AppStyles.textLight),
                    hintText: 'Buscar por tema o artista...',
                    hintStyle: AppStyles.subtitle,
                    border: InputBorder.none,
                  ),
                ),
              ),
            ),

            AppStyles.mediumSeparator,

            // 3. FILA DE CHIPS DE ÁNIMO
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  _buildMoodChip(Mood.amor),
                  _buildMoodChip(Mood.desamor),
                  _buildMoodChip(Mood.pasion),
                  _buildMoodChip(Mood.calma),
                ],
              ),
            ),

            AppStyles.mediumSeparator,

            // 4. Lista de canciones filtradas
            Expanded(
              child: _filteredSongs.isEmpty
                  ? Center(
                      child: Text(
                        'No se encontraron canciones',
                        style: AppStyles.bodyText,
                      ),
                    )
                  : ListView.builder(
                      padding: AppStyles.screenPadding,
                      itemCount: _filteredSongs.length,
                      itemBuilder: (context, index) {
                        final song = _filteredSongs[index];
                        return SongCard(
                          song: song,
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    SongDetailScreen(song: song),
                              ),
                            );
                          },
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  // Función para crear los chips
  Widget _buildMoodChip(Mood? mood) {
    final isSelected = _selectedMood == mood;

    String label;
    if (mood == null) {
      label = 'Todos';
    } else {
      label = mood.name[0].toUpperCase() + mood.name.substring(1);
    }

    Color chipColor;
    if (mood == null) {
      chipColor = AppStyles.primary;
    } else {
      switch (mood) {
        case Mood.amor:
          chipColor = AppStyles.amorColor;
          break;
        case Mood.desamor:
          chipColor = AppStyles.desamorColor;
          break;
        case Mood.pasion:
          chipColor = AppStyles.pasionColor;
          break;
        case Mood.calma:
          chipColor = AppStyles.calmaColor;
          break;
      }
    }

    return Padding(
      padding: const EdgeInsets.only(right: 4.0),
      child: FilterChip(
        label: Text(label),
        selected: isSelected,
        onSelected: (selected) {
          setState(() {
            _selectedMood = selected ? mood : null;
            _filterSongs();
          });
        },
        backgroundColor: AppStyles.surface,
        selectedColor: chipColor.withValues(alpha: 0.2),
        labelStyle: TextStyle(
          color: isSelected ? chipColor : Colors.white,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        ),
        checkmarkColor: chipColor,
        side: BorderSide(color: isSelected ? chipColor : Colors.transparent),
      ),
    );
  }
}
