import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/data.dart';
import '../../../core/models/models.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../core/providers/search_provider.dart';

class HomeView extends ConsumerWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final loc = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          loc.translate('see_of_st_mark'),
          style:
              const TextStyle(fontFamily: 'serif', fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            tooltip: 'Search database',
            onPressed: () {
              showSearch(
                context: context,
                delegate: CustomChurchSearchDelegate(ref),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Liturgical Header / Banner
            Container(
              padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 24),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: isDark
                      ? [const Color(0xFF00113A), const Color(0xFF0A1E52)]
                      : [const Color(0xFF00113A), const Color(0xFF1B3172)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(32),
                  bottomRight: Radius.circular(32),
                ),
              ),
              child: Column(
                children: [
                  const Text(
                    '☦',
                    style: TextStyle(
                      fontSize: 48,
                      color: Color(0xFFD4AF37),
                    ),
                  ).animate().scale(delay: 200.ms),
                  const SizedBox(height: 8),
                  Text(
                    loc.translate('app_title'),
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'serif',
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Established 42 AD • Patriarchate of Alexandria',
                    style: TextStyle(
                      color: Color(0xFFD4AF37),
                      fontSize: 12,
                      letterSpacing: 1.5,
                    ),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Daily Verse Callout
                  _buildDailyVerse(context, loc),
                  const SizedBox(height: 20),

                  // Today's Synaxarium Saints
                  Text(
                    loc.translate('commemorations'),
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: theme.colorScheme.primary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  ...kTodayCommemorations
                      .map((comm) => _buildCommemorationCard(context, comm)),
                  const SizedBox(height: 20),

                  // Parish Finder / Locator Quick Card
                  _buildParishFinderBanner(context, loc),
                  const SizedBox(height: 20),

                  // Pope Succession Spotlight Carousel
                  Text(
                    loc.translate('succession_st_mark'),
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: theme.colorScheme.primary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  _buildPopeCarousel(context),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDailyVerse(BuildContext context, AppLocalizations loc) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: theme.colorScheme.secondary.withOpacity(0.12),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: theme.colorScheme.secondary.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.auto_awesome, color: theme.colorScheme.secondary),
              const SizedBox(width: 8),
              Text(
                loc.translate('daily_verse'),
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: theme.colorScheme.secondary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Text(
            '"The Lord is my light and my salvation; whom shall I fear? The Lord is the strength of my life; of whom shall I be afraid?"',
            style: TextStyle(
              fontSize: 16,
              fontStyle: FontStyle.italic,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 8),
          const Align(
            alignment: Alignment.bottomRight,
            child: Text(
              "- Psalm 27:1 (NKJV)",
              style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
            ),
          ),
        ],
      ),
    ).animate().fadeIn(duration: 500.ms).slideY(begin: 0.1);
  }

  Widget _buildCommemorationCard(BuildContext context, Commemoration comm) {
    final theme = Theme.of(context);
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: theme.colorScheme.secondary.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(
            comm.id == 'comm1' ? Icons.church : Icons.auto_awesome,
            color: theme.colorScheme.secondary,
          ),
        ),
        title: Text(
          comm.title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(comm.description),
      ),
    );
  }

  Widget _buildParishFinderBanner(BuildContext context, AppLocalizations loc) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: theme.colorScheme.primary,
        borderRadius: BorderRadius.circular(16),
        image: const DecorationImage(
          image: NetworkImage(
              'https://images.unsplash.com/photo-1548625361-155de6c7f54a?auto=format&fit=crop&q=80&w=600'),
          fit: BoxFit.cover,
          opacity: 0.15,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            loc.translate('find_nearest_parish'),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            loc.translate('nearest_parish_sub'),
            style: const TextStyle(color: Colors.white70, fontSize: 13),
          ),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                    content:
                        Text("Calculating distance to nearest Cathedral...")),
              );
            },
            icon: const Icon(Icons.near_me, color: Colors.black87),
            label: const Text(
              "St. Mark Cathedral (0.8 mi)",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: theme.colorScheme.secondary,
              foregroundColor: Colors.black87,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPopeCarousel(BuildContext context) {
    return SizedBox(
      height: 180,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: kPopesSuccession.length,
        itemBuilder: (context, index) {
          final pope = kPopesSuccession[index];
          return Container(
            width: 300,
            margin: const EdgeInsets.only(right: 16),
            child: Card(
              clipBehavior: Clip.antiAlias,
              child: Row(
                children: [
                  Image.network(
                    pope.image,
                    width: 100,
                    height: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Container(
                      width: 100,
                      color: Colors.grey[800],
                      child: const Icon(Icons.person, color: Colors.white),
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "#${pope.number}",
                            style: TextStyle(
                              color: Theme.of(context).colorScheme.secondary,
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                            ),
                          ),
                          Text(
                            pope.name,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 14),
                          ),
                          Text(
                            pope.years,
                            style: const TextStyle(
                                fontSize: 12, color: Colors.grey),
                          ),
                          const Spacer(),
                          Text(
                            pope.achievement,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                                fontSize: 11, fontStyle: FontStyle.italic),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class CustomChurchSearchDelegate extends SearchDelegate {
  final WidgetRef ref;

  CustomChurchSearchDelegate(this.ref);

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      IconButton(
        icon: const Icon(Icons.clear),
        onPressed: () {
          query = '';
          ref.read(searchProvider.notifier).performSearch('');
        },
      ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.arrow_back),
      onPressed: () {
        close(context, null);
      },
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    ref.read(searchProvider.notifier).performSearch(query);
    final results = ref.watch(searchProvider);

    if (results.isEmpty) {
      return const Center(
        child: Text(
            "No orthodox articles, scriptures or hymns found matching query."),
      );
    }

    return ListView.builder(
      itemCount: results.length,
      itemBuilder: (context, index) {
        final res = results[index];
        return ListTile(
          leading: Icon(_getCategoryIcon(res.category),
              color: Theme.of(context).colorScheme.secondary),
          title: Text(res.title,
              style: const TextStyle(fontWeight: FontWeight.bold)),
          subtitle:
              Text(res.subtitle, maxLines: 2, overflow: TextOverflow.ellipsis),
          trailing: const Icon(Icons.chevron_right),
          onTap: () {
            close(context, null);
            // Dynamic deep navigation feedback
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                  content: Text(
                      "Loading section: ${res.category} for '${res.title}'")),
            );
          },
        );
      },
    );
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    if (query.trim().isEmpty) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.search_off, size: 60, color: Colors.grey),
            SizedBox(height: 12),
            Text("Search across Coptic Creed, Holy Books, and Hymn lyrics."),
          ],
        ),
      );
    }

    ref.read(searchProvider.notifier).performSearch(query);
    final results = ref.watch(searchProvider);

    return ListView.builder(
      itemCount: results.length,
      itemBuilder: (context, index) {
        final res = results[index];
        return ListTile(
          dense: true,
          title: Text(res.title),
          subtitle: Text(res.category),
          onTap: () {
            query = res.title;
            showResults(context);
          },
        );
      },
    );
  }

  IconData _getCategoryIcon(String category) {
    switch (category) {
      case 'Bible':
        return Icons.menu_book;
      case 'Agpeya':
        return Icons.access_time;
      case 'Popes':
        return Icons.history_edu;
      case 'Hymns':
        return Icons.music_note;
      case 'Synaxarium':
        return Icons.church;
      default:
        return Icons.search;
    }
  }
}
