import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:coptic_orthodox_church/core/theme/church_theme.dart';
import 'package:coptic_orthodox_church/core/localization/app_localizations.dart';
import 'package:coptic_orthodox_church/core/services/firebase_service.dart';
import 'package:coptic_orthodox_church/core/services/local_storage_service.dart';
import 'package:coptic_orthodox_church/core/providers/theme_provider.dart';
import 'package:coptic_orthodox_church/core/providers/locale_provider.dart';
import 'package:coptic_orthodox_church/features/home/views/home_view.dart';
import 'package:coptic_orthodox_church/features/bible/views/bible_view.dart';
import 'package:coptic_orthodox_church/features/liturgy/views/agpeya_view.dart';
import 'package:coptic_orthodox_church/features/liturgy/views/liturgy_view.dart';
import 'package:coptic_orthodox_church/features/hymns/views/hymns_view.dart';
import 'package:coptic_orthodox_church/features/assistant/views/assistant_view.dart';
import 'package:coptic_orthodox_church/features/profile/views/profile_view.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final localStorage = LocalStorageService();
  await localStorage.init();

  final firebaseService = FirebaseService();
  await firebaseService.initialize();

  runApp(
    const ProviderScope(
      child: CopticChurchApp(),
    ),
  );
}

// Router configuration using GoRouter
final GoRouter _router = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const SplashScreen(),
    ),
    GoRoute(
      path: '/home',
      builder: (context, state) => const MainNavigationShell(),
    ),
  ],
);

class CopticChurchApp extends ConsumerWidget {
  const CopticChurchApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = ref.watch(themeProvider);
    final locale = ref.watch(localeProvider);

    return MaterialApp.router(
      title: 'Coptic Orthodox Church',
      debugShowCheckedModeBanner: false,
      routerConfig: _router,
      theme: ChurchTheme.lightTheme,
      darkTheme: ChurchTheme.darkTheme,
      themeMode: isDark ? ThemeMode.dark : ThemeMode.light,
      locale: locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: const [
        AppLocalizationsDelegate(),
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
    );
  }
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // Simulate splash loading before navigating to home dashboard
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        context.go('/home');
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF00113A),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Coptic Cross / Symbol Placeholder
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                border: Border.all(color: const Color(0xFFD4AF37), width: 3),
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: const Text(
                '☦',
                style: TextStyle(
                  fontSize: 60,
                  color: Color(0xFFD4AF37),
                  fontFamily: 'serif',
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Coptic Orthodox Church',
              style: GoogleFonts.playfairDisplay(
                color: const Color(0xFFD4AF37),
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Established 42 AD • See of St. Mark',
              style: TextStyle(
                color: Colors.white60,
                fontSize: 12,
                letterSpacing: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class MainNavigationShell extends StatefulWidget {
  const MainNavigationShell({super.key});

  @override
  State<MainNavigationShell> createState() => _MainNavigationShellState();
}

class _MainNavigationShellState extends State<MainNavigationShell> {
  int _currentIndex = 0;

  final List<Widget> _tabs = [
    const HomeView(),
    const BibleView(),
    const AgpeyaView(),
    const LiturgyView(),
    const HymnsView(),
    const AssistantView(),
    const ProfileView(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _tabs,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFFD4AF37),
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.church), label: 'Home'),
          BottomNavigationBarItem(
              icon: Icon(Icons.book_outlined), label: 'Bible'),
          BottomNavigationBarItem(
              icon: Icon(Icons.access_time), label: 'Agpeya'),
          BottomNavigationBarItem(
              icon: Icon(Icons.menu_book), label: 'Liturgy'),
          BottomNavigationBarItem(icon: Icon(Icons.music_note), label: 'Hymns'),
          BottomNavigationBarItem(
              icon: Icon(Icons.assistant), label: 'Advisor'),
          BottomNavigationBarItem(
              icon: Icon(Icons.settings), label: 'Settings'),
        ],
      ),
    );
  }
}
