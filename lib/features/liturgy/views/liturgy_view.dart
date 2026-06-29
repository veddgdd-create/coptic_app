import 'package:flutter/material.dart';
import '../../../core/constants/data.dart';

class LiturgyView extends StatefulWidget {
  const LiturgyView({super.key});

  @override
  State<LiturgyView> createState() => _LiturgyViewState();
}

class _LiturgyViewState extends State<LiturgyView> {
  int _activeSegmentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Divine Liturgies Study'),
      ),
      body: Column(
        children: [
          // Liturgy Selection Header Tabs
          Container(
            padding: const EdgeInsets.symmetric(vertical: 12),
            color: theme.colorScheme.primary,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildLiturgyTab(0, "St. Basil Liturgy"),
                _buildLiturgyTab(1, "St. Gregory Liturgy"),
                _buildLiturgyTab(2, "St. Cyril Liturgy"),
              ],
            ),
          ),

          // Intro banner
          Container(
            padding: const EdgeInsets.all(12),
            color: theme.colorScheme.secondary.withOpacity(0.12),
            child: Row(
              children: [
                Icon(Icons.g_translate, color: theme.colorScheme.primary, size: 20),
                const SizedBox(width: 8),
                const Expanded(
                  child: Text(
                    "Dynamic study mode: Comparing Coptic Uncial scriptures alongside contemporary English interpretations.",
                    style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),

          // Interlinear Scrollable comparison list
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: kLiturgyParallel.length,
              itemBuilder: (context, index) {
                final text = kLiturgyParallel[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 20),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: theme.cardTheme.color,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: theme.colorScheme.secondary.withOpacity(0.2),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Coptic
                      Text(
                        text['coptic'] ?? '',
                        style: TextStyle(
                          color: theme.colorScheme.primary,
                          fontSize: 18,
                          fontFamily: 'serif',
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                      const Divider(),
                      const SizedBox(height: 8),
                      // English
                      Text(
                        text['english'] ?? '',
                        style: const TextStyle(
                          fontSize: 14,
                          height: 1.5,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLiturgyTab(int index, String title) {
    final isSelected = _activeSegmentIndex == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          _activeSegmentIndex = index;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFD4AF37) : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          title,
          style: TextStyle(
            color: isSelected ? Colors.black87 : Colors.white70,
            fontWeight: FontWeight.bold,
            fontSize: 13,
          ),
        ),
      ),
    );
  }
}
