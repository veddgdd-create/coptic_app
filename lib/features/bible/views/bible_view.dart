import 'package:flutter/material.dart';
import '../../../core/constants/data.dart';
import '../../../core/models/models.dart';

class BibleView extends StatefulWidget {
  const BibleView({super.key});

  @override
  State<BibleView> createState() => _BibleViewState();
}

class _BibleViewState extends State<BibleView> {
  String _selectedTestament = 'All';
  BibleBook? _selectedBook;
  int _selectedChapter = 1;
  bool _isParallelMode = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    // Filter books based on selected testament
    final filteredBooks = kBibleBooks.where((book) {
      if (_selectedTestament == 'All') return true;
      return book.testament == _selectedTestament;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Holy Scripture Reader'),
        actions: [
          IconButton(
            icon: Icon(
                _isParallelMode ? Icons.splitscreen : Icons.picture_in_picture),
            tooltip: _isParallelMode ? 'Single View' : 'Parallel Study View',
            onPressed: () {
              setState(() {
                _isParallelMode = !_isParallelMode;
              });
            },
          ),
        ],
      ),
      body: _selectedBook == null
          ? _buildBooksGrid(filteredBooks)
          : _buildScriptureReader(),
    );
  }

  Widget _buildBooksGrid(List<BibleBook> books) {
    final theme = Theme.of(context);
    return Column(
      children: [
        // Testament Segment Filter Tabs
        Container(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
          color: theme.colorScheme.primary.withOpacity(0.05),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children:
                ['All', 'Old', 'New', 'Deuterocanonical'].map((testament) {
              final isSelected = _selectedTestament == testament;
              return ChoiceChip(
                label: Text(testament),
                selected: isSelected,
                selectedColor: theme.colorScheme.secondary,
                onSelected: (selected) {
                  if (selected) {
                    setState(() {
                      _selectedTestament = testament;
                    });
                  }
                },
              );
            }).toList(),
          ),
        ),

        // Books Grid List
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: books.length,
            itemBuilder: (context, index) {
              final book = books[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: theme.colorScheme.primary.withOpacity(0.1),
                    child: Icon(
                      book.testament == 'New'
                          ? Icons.import_contacts
                          : Icons.menu_book,
                      color: theme.colorScheme.primary,
                    ),
                  ),
                  title: Text(
                    book.name,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    "${book.testament} Testament • ${book.chaptersCount} Chapters",
                    style: const TextStyle(fontSize: 12),
                  ),
                  trailing: SizedBox(
                    width: 80,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          "${book.progress.round()}% read",
                          style: const TextStyle(
                              fontSize: 11, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 4),
                        LinearProgressIndicator(
                          value: book.progress / 100,
                          backgroundColor: Colors.grey[300],
                          color: theme.colorScheme.secondary,
                        ),
                      ],
                    ),
                  ),
                  onTap: () {
                    setState(() {
                      _selectedBook = book;
                      _selectedChapter = 1;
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

  Widget _buildScriptureReader() {
    final theme = Theme.of(context);
    final bookName = _selectedBook!.name;
    final textLines = kScriptureTexts[bookName] ??
        [
          "In the beginning was the Word, and the Word was with God, and the Word was God.",
          "The same was in the beginning with God.",
          "All things were made by him; and without him was not any thing made that was made.",
          "In him was life; and the life was the light of men.",
          "And the light shineth in darkness; and the darkness comprehended it not."
        ];

    return WillPopScope(
      onWillPop: () async {
        setState(() {
          _selectedBook = null;
        });
        return false;
      },
      child: Column(
        children: [
          // Navigation Bar for Chapter and Back
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            color: theme.colorScheme.primary,
            child: Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.white),
                  onPressed: () {
                    setState(() {
                      _selectedBook = null;
                    });
                  },
                ),
                Expanded(
                  child: Text(
                    "$bookName - Chapter $_selectedChapter",
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                ),
                PopupMenuButton<int>(
                  icon: const Icon(Icons.list, color: Colors.white),
                  onSelected: (chapter) {
                    setState(() {
                      _selectedChapter = chapter;
                    });
                  },
                  itemBuilder: (context) {
                    return List.generate(
                            _selectedBook!.chaptersCount, (i) => i + 1)
                        .map((ch) => PopupMenuItem(
                              value: ch,
                              child: Text("Chapter $ch"),
                            ))
                        .toList();
                  },
                ),
              ],
            ),
          ),

          // Scripture Lines
          Expanded(
            child: _isParallelMode
                ? Row(
                    children: [
                      // English Panel
                      Expanded(
                        child: _buildVersesPanel(textLines, "KJV English"),
                      ),
                      const VerticalDivider(width: 1),
                      // Parallel study translation (e.g. Arabic Coptic translation simulator)
                      Expanded(
                        child: _buildVersesPanel(
                          textLines.map((v) => "[Parallel] $v").toList(),
                          "Study Commentary",
                          isSecondary: true,
                        ),
                      ),
                    ],
                  )
                : _buildVersesPanel(textLines, "Holy Bible text"),
          ),
        ],
      ),
    );
  }

  Widget _buildVersesPanel(List<String> verses, String label,
      {bool isSecondary = false}) {
    final theme = Theme.of(context);
    return Container(
      color: isSecondary
          ? theme.scaffoldBackgroundColor.withOpacity(0.9)
          : theme.cardTheme.color,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            color: theme.colorScheme.secondary.withOpacity(0.1),
            child: Text(
              label,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 11,
                color: theme.colorScheme.primary,
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: verses.length,
              itemBuilder: (context, index) {
                final verseNum = index + 1;
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.primary.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          "$verseNum",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                            color: theme.colorScheme.primary,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          verses[index],
                          style: const TextStyle(
                            fontSize: 15,
                            height: 1.5,
                          ),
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
}
