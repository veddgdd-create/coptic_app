import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../core/constants/data.dart';
import '../../../core/models/models.dart';

class AgpeyaView extends StatefulWidget {
  const AgpeyaView({super.key});

  @override
  State<AgpeyaView> createState() => _AgpeyaViewState();
}

class _AgpeyaViewState extends State<AgpeyaView> {
  AgpeyaHour? _selectedHour;
  bool _isPlayingAudio = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Agpeya Hours of Prayer'),
      ),
      body: _selectedHour == null
          ? _buildHourSelectionList()
          : _buildHourDetailReader(),
    );
  }

  Widget _buildHourSelectionList() {
    final theme = Theme.of(context);
    return Column(
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          color: theme.colorScheme.primary,
          child: const Column(
            children: [
              Text(
                'Ⲡⲓⲁϫⲡⲓⲁ',
                style: TextStyle(
                  color: Color(0xFFD4AF37),
                  fontSize: 28,
                  fontFamily: 'serif',
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 4),
              Text(
                'The Book of Canonical Hours',
                style: TextStyle(color: Colors.white70, fontSize: 13),
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: kAgpeyaHours.length,
            itemBuilder: (context, index) {
              final hr = kAgpeyaHours[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 16),
                child: InkWell(
                  onTap: () {
                    setState(() {
                      _selectedHour = hr;
                    });
                  },
                  borderRadius: BorderRadius.circular(16),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: theme.colorScheme.secondary.withOpacity(0.12),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            hr.id == "first" ? Icons.wb_sunny : Icons.access_time_filled,
                            color: theme.colorScheme.secondary,
                            size: 28,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "${hr.title} • ${hr.time}",
                                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                              ),
                              Text(
                                hr.copticTitle,
                                style: TextStyle(
                                  color: theme.colorScheme.secondary,
                                  fontWeight: FontWeight.bold,
                                  fontFamily: 'serif',
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                hr.subtitle,
                                style: const TextStyle(color: Colors.grey, fontSize: 12),
                              ),
                            ],
                          ),
                        ),
                        const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildHourDetailReader() {
    final theme = Theme.of(context);
    final hr = _selectedHour!;

    return WillPopScope(
      onWillPop: () async {
        setState(() {
          _selectedHour = null;
          _isPlayingAudio = false;
        });
        return false;
      },
      child: Column(
        children: [
          // Hour header inside prayer view
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            color: theme.colorScheme.primary,
            child: Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.white),
                  onPressed: () {
                    setState(() {
                      _selectedHour = null;
                      _isPlayingAudio = false;
                    });
                  },
                ),
                Expanded(
                  child: Column(
                    children: [
                      Text(
                        hr.title,
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                      ),
                      Text(
                        hr.copticTitle,
                        style: TextStyle(
                          color: theme.colorScheme.secondary,
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                          fontFamily: 'serif',
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: Icon(
                    _isPlayingAudio ? Icons.pause_circle_filled : Icons.play_circle_filled,
                    color: theme.colorScheme.secondary,
                    size: 28,
                  ),
                  onPressed: () {
                    setState(() {
                      _isPlayingAudio = !_isPlayingAudio;
                    });
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          _isPlayingAudio
                              ? "Playing audio companion chanting of ${hr.title}..."
                              : "Audio chanting paused.",
                        ),
                        duration: const Duration(seconds: 1),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),

          // Intercession guide overlay if audio is playing
          if (_isPlayingAudio)
            Container(
              color: theme.colorScheme.secondary.withOpacity(0.12),
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
              child: Row(
                children: [
                  Icon(Icons.spatial_audio_off, color: theme.colorScheme.secondary, size: 18),
                  const SizedBox(width: 8),
                  const Expanded(
                    child: Text(
                      "Listening to Deacons Chanting (Chant Stream Enabled)",
                      style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                    ),
                  ),
                  const Text(
                    "02:42 / 18:00",
                    style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ).animate().slideY(begin: -1),

          // Scripture and Prayer content
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                // Introduction
                _buildSectionHeader("Introductory Prayers"),
                const Text(
                  "Let us give thanks to the beneficent and merciful God, the Father of our Lord, God, and Savior Jesus Christ...",
                  style: TextStyle(fontSize: 15, height: 1.5),
                ),
                const SizedBox(height: 20),

                // Gospel reading
                _buildSectionHeader("The Holy Gospel"),
                Text(
                  hr.gospel,
                  style: const TextStyle(fontSize: 15, fontStyle: FontStyle.italic, height: 1.5),
                ),
                const SizedBox(height: 20),

                // Psalms section
                _buildSectionHeader("Selections from the Psalms"),
                ...hr.psalms.map((p) => Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Psalm ${p.number}",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: theme.colorScheme.secondary,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            p.text,
                            style: const TextStyle(fontSize: 14, height: 1.5),
                          ),
                        ],
                      ),
                    )),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: theme.colorScheme.primary,
            ),
          ),
          const Divider(thickness: 1.5, color: Color(0xFFD4AF37)),
        ],
      ),
    );
  }
}
