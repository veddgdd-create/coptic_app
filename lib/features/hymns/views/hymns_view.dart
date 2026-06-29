import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../core/constants/data.dart';
import '../../../core/models/models.dart';

class HymnsView extends StatefulWidget {
  const HymnsView({super.key});

  @override
  State<HymnsView> createState() => _HymnsViewState();
}

class _HymnsViewState extends State<HymnsView> {
  HymnTrack? _selectedTrack;
  bool _isPlaying = false;
  String _activeLanguage = 'English';

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Hymns & Chants Library'),
      ),
      body: Stack(
        children: [
          _buildTracksList(),
          if (_selectedTrack != null) _buildMiniPlayer(),
        ],
      ),
    );
  }

  Widget _buildTracksList() {
    final theme = Theme.of(context);
    return Column(
      children: [
        // Category chips
        Container(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
          color: theme.colorScheme.primary.withOpacity(0.05),
          child: Row(
            children: ['All Chants', 'Great Lent', 'Pascha', 'Divine Liturgy']
                .map((cat) {
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: ChoiceChip(
                  label: Text(cat),
                  selected: cat == 'All Chants',
                  onSelected: (selected) {},
                ),
              );
            }).toList(),
          ),
        ),

        // Hymn Tracks List
        Expanded(
          child: ListView.builder(
            padding:
                const EdgeInsets.only(left: 16, right: 16, top: 16, bottom: 90),
            itemCount: kHymnsLibrary.length,
            itemBuilder: (context, index) {
              final track = kHymnsLibrary[index];
              final isCurrent = _selectedTrack?.id == track.id;

              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: isCurrent
                        ? theme.colorScheme.secondary.withOpacity(0.2)
                        : theme.colorScheme.primary.withOpacity(0.1),
                    child: Icon(
                      isCurrent && _isPlaying
                          ? Icons.pause_circle
                          : Icons.play_arrow,
                      color: isCurrent
                          ? theme.colorScheme.secondary
                          : theme.colorScheme.primary,
                    ),
                  ),
                  title: Text(
                    track.title,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: isCurrent ? theme.colorScheme.secondary : null,
                    ),
                  ),
                  subtitle: Text("${track.category} • ${track.duration}"),
                  trailing: const Icon(Icons.music_note,
                      size: 16, color: Colors.grey),
                  onTap: () {
                    setState(() {
                      _selectedTrack = track;
                      _isPlaying = true;
                    });
                  },
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildMiniPlayer() {
    final theme = Theme.of(context);
    final track = _selectedTrack!;

    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: GestureDetector(
        onTap: () => _showFullPlayerModal(context),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: theme.colorScheme.primary,
            boxShadow: const [
              BoxShadow(
                  color: Colors.black26, blurRadius: 10, offset: Offset(0, -2))
            ],
          ),
          child: SafeArea(
            top: false,
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.secondary.withOpacity(0.2),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.music_note, color: Color(0xFFD4AF37)),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        track.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                            color: Colors.white, fontWeight: FontWeight.bold),
                      ),
                      Text(
                        track.category,
                        style: const TextStyle(
                            color: Colors.white70, fontSize: 11),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: Icon(
                    _isPlaying ? Icons.pause : Icons.play_arrow,
                    color: Colors.white,
                  ),
                  onPressed: () {
                    setState(() {
                      _isPlaying = !_isPlaying;
                    });
                  },
                ),
                IconButton(
                  icon: const Icon(Icons.close, color: Colors.white70),
                  onPressed: () {
                    setState(() {
                      _selectedTrack = null;
                      _isPlaying = false;
                    });
                  },
                ),
              ],
            ),
          ),
        ),
      ).animate().slideY(begin: 1, duration: 300.ms),
    );
  }

  void _showFullPlayerModal(BuildContext context) {
    final theme = Theme.of(context);
    final track = _selectedTrack!;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: theme.colorScheme.primary,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            final activeLyrics = _activeLanguage == 'Coptic'
                ? track.lyrics.coptic
                : _activeLanguage == 'Arabic'
                    ? track.lyrics.arabic
                    : track.lyrics.english;

            return Container(
              height: MediaQuery.of(context).size.height * 0.85,
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  // Handle indicator
                  Container(
                    width: 40,
                    height: 5,
                    decoration: BoxDecoration(
                      color: Colors.white24,
                      borderRadius: BorderRadius.circular(2.5),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Title & Category
                  Text(
                    track.title,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'serif',
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    track.category,
                    style:
                        const TextStyle(color: Color(0xFFD4AF37), fontSize: 13),
                  ),

                  const SizedBox(height: 32),

                  // Animated Visualizer or Album Art
                  Container(
                    height: 120,
                    alignment: Alignment.center,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(10, (index) {
                        return Container(
                          width: 6,
                          height:
                              _isPlaying ? (20.0 + (index % 3) * 20.0) : 10.0,
                          margin: const EdgeInsets.symmetric(horizontal: 3),
                          decoration: BoxDecoration(
                            color: const Color(0xFFD4AF37),
                            borderRadius: BorderRadius.circular(3),
                          ),
                        ).animate(target: _isPlaying ? 1.0 : 0.0).scaleY(
                              duration: 500.ms,
                              curve: Curves.easeInOut,
                            );
                      }),
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Lyrics Language Selector Tabs
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: ['English', 'Coptic', 'Arabic'].map((lang) {
                      final isSel = _activeLanguage == lang;
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 6),
                        child: TextButton(
                          onPressed: () {
                            setModalState(() {
                              _activeLanguage = lang;
                            });
                          },
                          style: TextButton.styleFrom(
                            backgroundColor: isSel
                                ? const Color(0xFFD4AF37)
                                : Colors.white10,
                            foregroundColor:
                                isSel ? Colors.black87 : Colors.white,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16)),
                          ),
                          child: Text(lang),
                        ),
                      );
                    }).toList(),
                  ),

                  const SizedBox(height: 20),

                  // Lyrics Panel
                  Expanded(
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.black12,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: SingleChildScrollView(
                        child: Text(
                          activeLyrics,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: _activeLanguage == 'Coptic' ? 20 : 16,
                            height: 1.6,
                            fontFamily:
                                _activeLanguage == 'Coptic' ? 'serif' : null,
                          ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Player controls
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IconButton(
                        iconSize: 32,
                        icon: const Icon(Icons.skip_previous,
                            color: Colors.white),
                        onPressed: () {},
                      ),
                      const SizedBox(width: 16),
                      FloatingActionButton(
                        backgroundColor: const Color(0xFFD4AF37),
                        child: Icon(
                          _isPlaying ? Icons.pause : Icons.play_arrow,
                          color: Colors.black87,
                          size: 32,
                        ),
                        onPressed: () {
                          setModalState(() {
                            _isPlaying = !_isPlaying;
                          });
                          setState(() {});
                        },
                      ),
                      const SizedBox(width: 16),
                      IconButton(
                        iconSize: 32,
                        icon: const Icon(Icons.skip_next, color: Colors.white),
                        onPressed: () {},
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
