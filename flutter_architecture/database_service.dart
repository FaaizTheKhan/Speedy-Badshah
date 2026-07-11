import 'package:cloud_firestore/cloud_firestore.dart';

/// A service to initialize and configure Firebase/Firestore
class FirebaseService {
  /// Initializes Firestore with offline persistence enabled.
  /// This ensures that during 4G/5G network drops, the app can still
  /// read cached data and queue writes for when the network returns.
  static void initializeFirestore() {
    FirebaseFirestore.instance.settings = const Settings(
      persistenceEnabled: true,
      cacheSizeBytes: Settings.CACHE_SIZE_UNLIMITED,
    );
  }
}
