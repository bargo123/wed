import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:preferences/preferences.dart';
import 'package:wesal/core/constants/app_constants.dart';

class PresenceService {
  final FirebaseFirestore _firestore;
  final FirebaseAuth _auth;
  final WesalPreferences _preferences;
  
  Timer? _heartbeatTimer;
  Timer? _offlineTimer;
  bool _isOnline = false;

  PresenceService({
    required FirebaseFirestore firestore,
    required FirebaseAuth auth,
    required WesalPreferences preferences,
  }) : _firestore = firestore,
       _auth = auth,
       _preferences = preferences;

  /// Initialize presence tracking
  Future<void> initialize() async {
    final user = _auth.currentUser;
    if (user != null) {
      await _setUserOnline();
      _startHeartbeat();
      _setupAuthStateListener();
    }
  }

  /// Set user as online
  Future<void> _setUserOnline() async {
    final userId = _preferences.getValue(AppConstants.uid, "");
    if (userId.isNotEmpty) {
      await _firestore.collection(AppConstants.users).doc(userId).update({
        'isOnline': true,
        'lastSeen': FieldValue.serverTimestamp(),
      });
      _isOnline = true;
    }
  }

  /// Set user as offline
  Future<void> _setUserOffline() async {
    final userId = _preferences.getValue(AppConstants.uid, "");
    if (userId.isNotEmpty) {
      await _firestore.collection(AppConstants.users).doc(userId).update({
        'isOnline': false,
        'lastSeen': FieldValue.serverTimestamp(),
      });
      _isOnline = false;
    }
  }

  /// Start heartbeat to maintain online status
  void _startHeartbeat() {
    _heartbeatTimer?.cancel();
    _heartbeatTimer = Timer.periodic(const Duration(seconds: 30), (timer) {
      if (_isOnline) {
        _updateLastSeen();
      }
    });
  }

  /// Update last seen timestamp
  Future<void> _updateLastSeen() async {
    final userId = _preferences.getValue(AppConstants.uid, "");
    if (userId.isNotEmpty) {
      await _firestore.collection(AppConstants.users).doc(userId).update({
        'lastSeen': FieldValue.serverTimestamp(),
      });
    }
  }

  /// Setup auth state listener
  void _setupAuthStateListener() {
    _auth.authStateChanges().listen((user) {
      if (user != null) {
        _setUserOnline();
        _startHeartbeat();
      } else {
        _setUserOffline();
        _stopHeartbeat();
      }
    });
  }

  /// Stop heartbeat timer
  void _stopHeartbeat() {
    _heartbeatTimer?.cancel();
    _offlineTimer?.cancel();
  }

  /// Manually set user online (when app comes to foreground)
  Future<void> setOnline() async {
    if (!_isOnline) {
      await _setUserOnline();
      _startHeartbeat();
    }
  }

  /// Manually set user offline (when app goes to background)
  Future<void> setOffline() async {
    if (_isOnline) {
      await _setUserOffline();
      _stopHeartbeat();
    }
  }

  /// Get user online status stream
  Stream<bool> getUserOnlineStatus(String userId) {
    return _firestore
        .collection(AppConstants.users)
        .doc(userId)
        .snapshots()
        .map((doc) => doc.data()?['isOnline'] ?? false);
  }

  /// Get user last seen stream
  Stream<DateTime?> getUserLastSeen(String userId) {
    return _firestore
        .collection(AppConstants.users)
        .doc(userId)
        .snapshots()
        .map((doc) {
      final lastSeen = doc.data()?['lastSeen'];
      if (lastSeen is Timestamp) {
        return lastSeen.toDate();
      }
      return null;
    });
  }

  /// Get user presence info (online status + last seen)
  Stream<Map<String, dynamic>> getUserPresence(String userId) {
    return _firestore
        .collection(AppConstants.users)
        .doc(userId)
        .snapshots()
        .map((doc) {
      final data = doc.data();
      final isOnline = data?['isOnline'] ?? false;
      final lastSeen = data?['lastSeen'];
      
      DateTime? lastSeenDate;
      if (lastSeen is Timestamp) {
        lastSeenDate = lastSeen.toDate();
      }
      
      return {
        'isOnline': isOnline,
        'lastSeen': lastSeenDate,
      };
    });
  }

  /// Dispose resources
  void dispose() {
    _stopHeartbeat();
    _setUserOffline();
  }
}
