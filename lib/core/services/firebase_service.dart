import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

class FirebaseService {
  static final FirebaseService _instance = FirebaseService._internal();
  factory FirebaseService() => _instance;
  FirebaseService._internal();

  bool _isInitialized = false;
  bool get isInitialized => _isInitialized;

  FirebaseAuth? _auth;
  FirebaseFirestore? _firestore;

  FirebaseAuth get auth {
    if (!_isInitialized) throw StateError("Firebase has not been initialized. Call initialize() first.");
    return _auth!;
  }

  FirebaseFirestore get firestore {
    if (!_isInitialized) throw StateError("Firebase has not been initialized. Call initialize() first.");
    return _firestore!;
  }

  /// Initializes Firebase with safety guardrails if Google services files are missing
  Future<void> initialize() async {
    if (_isInitialized) return;

    try {
      // In web, android, or iOS runtimes, this will boot the default credentials from config files.
      await Firebase.initializeApp();
      _auth = FirebaseAuth.instance;
      _firestore = FirebaseFirestore.instance;
      _isInitialized = true;
      debugPrint("Firebase successfully initialized in production mode.");
    } catch (e) {
      debugPrint("Firebase initialisation warning: ${e.toString()}");
      debugPrint("Falling back to local isolated storage mode (Fully Offline Compatible).");
      _isInitialized = false;
    }
  }

  // --- AUTHENTICATION MODULE ---

  Stream<User?> get authStateChanges {
    if (!_isInitialized) return const Stream.empty();
    return auth.authStateChanges();
  }

  User? get currentUser => _isInitialized ? auth.currentUser : null;

  Future<UserCredential?> signInAnonymously() async {
    if (!_isInitialized) {
      debugPrint("Auth warning: Operating in local offline guest mode.");
      return null;
    }
    try {
      return await auth.signInAnonymously();
    } catch (e) {
      debugPrint("Anonymous login failed: $e");
      rethrow;
    }
  }

  Future<UserCredential?> signUpWithEmail(String email, String password) async {
    if (!_isInitialized) return null;
    try {
      return await auth.createUserWithEmailAndPassword(email: email, password: password);
    } catch (e) {
      debugPrint("Sign-up failed: $e");
      rethrow;
    }
  }

  Future<UserCredential?> signInWithEmail(String email, String password) async {
    if (!_isInitialized) return null;
    try {
      return await auth.signInWithEmailAndPassword(email: email, password: password);
    } catch (e) {
      debugPrint("Sign-in failed: $e");
      rethrow;
    }
  }

  Future<void> signOut() async {
    if (!_isInitialized) return;
    await auth.signOut();
  }

  // --- FIRESTORE USER PROFILE & SYNC ---

  Future<void> saveUserProfile(String userId, Map<String, dynamic> data) async {
    if (!_isInitialized) return;
    try {
      await firestore.collection('users').doc(userId).set(
        {
          ...data,
          'updatedAt': FieldValue.serverTimestamp(),
        },
        SetOptions(merge: true),
      );
    } catch (e) {
      debugPrint("Failed to sync profile: $e");
    }
  }

  Future<Map<String, dynamic>?> getUserProfile(String userId) async {
    if (!_isInitialized) return null;
    try {
      final doc = await firestore.collection('users').doc(userId).get();
      return doc.data();
    } catch (e) {
      debugPrint("Failed to fetch profile: $e");
      return null;
    }
  }

  Future<void> syncLocalFavorites(String userId, List<String> favoritesList) async {
    if (!_isInitialized) return;
    try {
      await firestore.collection('users').doc(userId).collection('preferences').doc('favorites').set({
        'items': favoritesList,
        'synchronizedAt': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      debugPrint("Firestore synchronization error: $e");
    }
  }
}
