import 'package:flutter/material.dart';
import 'package:guitar_mood/data/navigation_manager.dart';
import 'package:guitar_mood/models/song.dart';
import 'package:guitar_mood/screens/song_detail_screen.dart';
import 'package:guitar_mood/services/song_service.dart';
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
  Mood? _selectedMood;

  @override
  void initState() {
    super.initState();
    searchQuery.addListener(_onSearchQueryChanged);
  }

  void _onSearchQueryChanged() {
    if (searchQuery.value.isNotEmpty) {
      _searchController.text = searchQuery.value;
      setState(() {}); // Reconstruye para aplicar el filtro
    }
  }

  @override
  void dispose() {
    searchQuery.removeListener(_onSearchQueryChanged);
    _searchController.dispose();
    super.dispose();
  }

  /// Filtra una lista de canciones según el texto del buscador y el mood seleccionado.
  List<Song> _filterSongs(List<Song> songs) {
    final query = _searchController.text.toLowerCase().trim();
    return songs.where((song) {
      final matchesText =
          query.isEmpty ||
          song.title.toLowerCase().contains(query) ||
          song.artist.toLowerCase().contains(query);
      final matchesMood = _selectedMood == null || song.mood == _selectedMood;
      return matchesText && matchesMood;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppStyles.background,
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Header integrado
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
                  onChanged: (_) => setState(() {}),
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

            // 3. Fila de chips de ánimo
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  // _buildMoodChip(null), // Desactivo [Todos], si luego por UX lo puedo activar
                  _buildMoodChip(Mood.amor),
                  _buildMoodChip(Mood.desamor),
                  _buildMoodChip(Mood.pasion),
                  _buildMoodChip(Mood.calma),
                ],
              ),
            ),

            AppStyles.smallSeparator,

            // 4. Lista de canciones filtradas (desde Firestore)
            Expanded(
              child: StreamBuilder<List<Song>>(
                stream: SongService().getSongsStream(),
                builder: (context, snapshot) {
                  // Mientras carga por primera vez
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(
                      child: CircularProgressIndicator(color: Colors.white),
                    );
                  }

                  // Si hay error
                  if (snapshot.hasError) {
                    return Center(
                      child: Padding(
                        padding: AppStyles.screenPadding,
                        child: Text(
                          'Error al cargar canciones:\n${snapshot.error}',
                          textAlign: TextAlign.center,
                          style: const TextStyle(color: Colors.white70),
                        ),
                      ),
                    );
                  }

                  final allSongs = snapshot.data ?? <Song>[];
                  final filtered = _filterSongs(allSongs);

                  if (filtered.isEmpty) {
                    return Center(
                      child: Padding(
                        padding: AppStyles.screenPadding,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.search_off,
                              size: 64,
                              color: AppStyles.textLight,
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'No se encontraron canciones',
                              style: AppStyles.bodyText,
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    );
                  }

                  return ListView.builder(
                    padding: AppStyles.screenPadding,
                    itemCount: filtered.length,
                    itemBuilder: (context, index) {
                      final song = filtered[index];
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
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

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
