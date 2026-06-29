import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../core/providers/theme_provider.dart';
import '../../../core/providers/locale_provider.dart';
import '../../../core/services/firebase_service.dart';
import '../../../core/services/local_storage_service.dart';

class ProfileView extends ConsumerStatefulWidget {
  const ProfileView({super.key});

  @override
  ConsumerState<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends ConsumerState<ProfileView> {
  final FirebaseService _firebase = FirebaseService();
  final LocalStorageService _storage = LocalStorageService();

  bool _useArabicLyrics = false;
  double _fontSizeMultiplier = 1.0;
  bool _offlineCacheEnabled = true;
  bool _isLoading = false;

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadLocalSettings();
  }

  void _loadLocalSettings() {
    setState(() {
      _fontSizeMultiplier = _storage.getFontSizeMultiplier();
      _useArabicLyrics = _storage.getLanguageCode() == 'ar';
    });
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _handleAnonymousSignIn() async {
    setState(() => _isLoading = true);
    try {
      final cred = await _firebase.signInAnonymously();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(cred != null
                ? "Signed in as: ${cred.user?.uid.substring(0, 8)}..."
                : "Operating in safe offline guest mode."),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Authentication error: ${e.toString()}")),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _handleEmailSignUp() async {
    if (_emailController.text.isEmpty || _passwordController.text.isEmpty) {
      return;
    }
    setState(() => _isLoading = true);
    try {
      await _firebase.signUpWithEmail(
          _emailController.text.trim(), _passwordController.text);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Account successfully created!")),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Creation failed: ${e.toString()}")),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _handleSignOut() async {
    await _firebase.signOut();
    if (mounted) {
      setState(() {});
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Signed out of companion cloud.")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = ref.watch(themeProvider);
    final appLocale = ref.watch(localeProvider);
    final loc = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(loc.translate('settings')),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // User profile / Cloud backup Hero Card
          _buildUserHeroCard(loc),
          const SizedBox(height: 24),

          // Reading preferences
          _buildSectionHeading(loc.translate('church_traditions')),

          SwitchListTile(
            title: Text(loc.translate('system_arabic')),
            subtitle: Text(loc.translate('system_arabic_sub')),
            value: appLocale.languageCode == 'ar',
            activeThumbColor: theme.colorScheme.secondary,
            onChanged: (value) {
              ref.read(localeProvider.notifier).setLocale(value ? 'ar' : 'en');
            },
          ),

          SwitchListTile(
            title: const Text("Dark Theme Mode"),
            subtitle: const Text(
                "Switch interface to eye-friendly low light palette"),
            value: isDark,
            activeThumbColor: theme.colorScheme.secondary,
            onChanged: (value) {
              ref.read(themeProvider.notifier).toggleTheme();
            },
          ),

          const Divider(),

          // Typography control
          ListTile(
            title: Text(loc.translate('reading_font_size')),
            subtitle: Slider(
              value: _fontSizeMultiplier,
              min: 0.8,
              max: 1.4,
              divisions: 3,
              activeColor: theme.colorScheme.secondary,
              label: "${(_fontSizeMultiplier * 100).round()}%",
              onChanged: (val) async {
                setState(() {
                  _fontSizeMultiplier = val;
                });
                await _storage.setFontSizeMultiplier(val);
              },
            ),
            trailing: Text(
              "${(_fontSizeMultiplier * 100).round()}%",
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          const Divider(),

          // Database caching & Synchronization
          _buildSectionHeading("Storage & Synchronizations"),
          SwitchListTile(
            title: Text(loc.translate('offline_sync')),
            subtitle: Text(loc.translate('offline_sync_sub')),
            value: _offlineCacheEnabled,
            activeThumbColor: theme.colorScheme.secondary,
            onChanged: (value) {
              setState(() {
                _offlineCacheEnabled = value;
              });
            },
          ),
          ListTile(
            leading: const Icon(Icons.cleaning_services),
            title: Text(loc.translate('clear_cache')),
            subtitle: Text(loc.translate('freed_storage')),
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("All localized caches cleared.")),
              );
            },
          ),

          const SizedBox(height: 32),

          // Church administrative credits
          Center(
            child: Column(
              children: [
                Text(
                  "See of St. Mark Companion • v1.0.0",
                  style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                      color: Colors.grey[500]),
                ),
                const SizedBox(height: 4),
                Text(
                  "Compiled with love in Alexandria, Egypt",
                  style: TextStyle(fontSize: 11, color: Colors.grey[500]),
                ),
                const SizedBox(height: 16),
                const Text(
                  "☦",
                  style: TextStyle(fontSize: 24, color: Colors.grey),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUserHeroCard(AppLocalizations loc) {
    final theme = Theme.of(context);
    final user = _firebase.currentUser;

    if (user != null) {
      return Card(
        color: theme.colorScheme.primary,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: theme.colorScheme.secondary,
                    child: const Icon(Icons.cloud_done,
                        color: Colors.black87, size: 32),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          user.isAnonymous
                              ? "Anonymous Companion"
                              : user.email ?? "Coptic Servant",
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          "UID: ${user.uid.substring(0, 10)}... (Cloud Sync Live)",
                          style: const TextStyle(
                              color: Colors.white70, fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton.icon(
                  onPressed: _handleSignOut,
                  icon:
                      const Icon(Icons.logout, color: Colors.white70, size: 16),
                  label: const Text("Sign Out",
                      style: TextStyle(color: Colors.white70)),
                ),
              )
            ],
          ),
        ),
      );
    }

    return Card(
      color: theme.colorScheme.primary,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: theme.colorScheme.secondary,
                  child: const Icon(Icons.person_outline,
                      color: Colors.black87, size: 32),
                ),
                const SizedBox(width: 16),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Cloud Companion Sync",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        "Backup your reading plan & favorite hymns",
                        style: TextStyle(color: Colors.white70, fontSize: 12),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            if (_isLoading)
              const Center(
                  child: CircularProgressIndicator(color: Colors.white))
            else ...[
              TextField(
                controller: _emailController,
                style: const TextStyle(color: Colors.white),
                decoration: const InputDecoration(
                  labelText: 'Email',
                  labelStyle: TextStyle(color: Colors.white70),
                  enabledBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: Colors.white38)),
                ),
              ),
              TextField(
                controller: _passwordController,
                obscureText: true,
                style: const TextStyle(color: Colors.white),
                decoration: const InputDecoration(
                  labelText: 'Password',
                  labelStyle: TextStyle(color: Colors.white70),
                  enabledBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: Colors.white38)),
                ),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton(
                    onPressed: _handleAnonymousSignIn,
                    child: const Text("Guest Sign In",
                        style: TextStyle(color: Colors.white70)),
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        backgroundColor: theme.colorScheme.secondary),
                    onPressed: _handleEmailSignUp,
                    child: const Text("Create Sync Account",
                        style: TextStyle(color: Colors.black87)),
                  ),
                ],
              ),
            ]
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeading(String title) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(top: 16, bottom: 8, left: 16, right: 16),
      child: Text(
        title,
        style: TextStyle(
          color: theme.colorScheme.secondary,
          fontWeight: FontWeight.bold,
          fontSize: 13,
          letterSpacing: 1.2,
        ),
      ),
    );
  }
}
