import 'package:flutter/foundation.dart';
import 'package:mobx/mobx.dart';
import 'package:injectable/injectable.dart';
import 'package:firebase_auth/firebase_auth.dart' hide User;
import 'package:firebase_auth/firebase_auth.dart' as firebase_auth show User;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_sign_in/google_sign_in.dart';
import '../entities/auth.dart';
import '../entities/user_type.dart';
import 'subscription_store.dart';

part 'auth_store.g.dart';

@singleton
class AuthStore = _AuthStore with _$AuthStore;

abstract class _AuthStore with Store {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final SubscriptionStore _subscriptionStore;

  _AuthStore(this._subscriptionStore);

  @observable
  bool isReady = false;

  @observable
  Auth? auth;

  @observable
  bool isLoading = false;

  @observable
  String? errorMessage;

  @computed
  bool get isAuthenticated {
    if (!isReady) return false;
    return auth != null;
  }

  @action
  Future<void> initiate() async {
    try {
      await _subscriptionStore.checkSubscriptionStatus();
      
      reaction((_) => _subscriptionStore.isSubscribed, (_) {
        _updateUserType();
      });

      final firebaseUser = _firebaseAuth.currentUser;
      if (firebaseUser != null) {
        await _loadUserData(firebaseUser);
      }
      isReady = true;

      _firebaseAuth.authStateChanges().listen((firebaseUser) async {
        if (firebaseUser != null) {
          await _loadUserData(firebaseUser);
        } else {
          auth = null;
        }
      });
    } catch (e) {
      isReady = true;
    }
  }

  void _updateUserType() {
    final currentAuth = auth;
    if (currentAuth == null) return;

    final userType = _subscriptionStore.isSubscribed 
        ? UserType.pro 
        : UserType.regular;

    final updatedUser = currentAuth.user.copyWith(userType: userType);
    auth = Auth(jwt: currentAuth.jwt, user: updatedUser);
  }

  Future<void> _loadUserData(firebase_auth.User firebaseUser) async {
    String? jwt;
    String? name;
    bool? notificationsEnabled;
    int? dayStartTime;
    int? dayEndTime;
    int? dailyEstimate;
    
    try {
      try {
        jwt = await firebaseUser.getIdToken();
      } catch (e) {
        debugPrint('Error getting ID token: $e');
        jwt = '';
      }

      try {
        final userDoc = await _firestore
            .collection('users')
            .doc(firebaseUser.uid)
            .get();
        final userData = userDoc.data();

        if (userData != null && userData['name'] != null) {
          final nameValue = userData['name'];
          if (nameValue is String) {
            name = nameValue;
          } else {
            name = firebaseUser.displayName;
          }
        } else {
          name = firebaseUser.displayName;
        }

        if (userData != null && userData['notificationsEnabled'] != null) {
          notificationsEnabled = userData['notificationsEnabled'] as bool?;
        } else {
          notificationsEnabled = true;
        }

        if (userData != null && userData['dayStartTime'] != null) {
          dayStartTime = userData['dayStartTime'] as int?;
        }

        if (userData != null && userData['dayEndTime'] != null) {
          dayEndTime = userData['dayEndTime'] as int?;
        }

        if (userData != null && userData['dailyEstimate'] != null) {
          dailyEstimate = userData['dailyEstimate'] as int?;
        }
      } catch (e) {
        debugPrint('Error loading Firestore user data: $e');
        name = firebaseUser.displayName;
        notificationsEnabled = true;
      }

      final userType = _subscriptionStore.isSubscribed 
          ? UserType.pro 
          : UserType.regular;

      final user = User(
        id: firebaseUser.uid,
        email: firebaseUser.email,
        name: name ?? firebaseUser.displayName,
        notificationsEnabled: notificationsEnabled ?? true,
        dayStartTime: dayStartTime,
        dayEndTime: dayEndTime,
        dailyEstimate: dailyEstimate,
        userType: userType,
      );

      auth = Auth(jwt: jwt ?? '', user: user);
    } catch (e, stackTrace) {
      debugPrint('Error in _loadUserData: $e');
      debugPrint('Stack Trace: $stackTrace');
      
      final userType = _subscriptionStore.isSubscribed 
          ? UserType.pro 
          : UserType.regular;

      final user = User(
        id: firebaseUser.uid,
        email: firebaseUser.email,
        name: firebaseUser.displayName,
        notificationsEnabled: true,
        userType: userType,
      );

      try {
        jwt = await firebaseUser.getIdToken();
      } catch (e) {
        jwt = '';
      }
      
      auth = Auth(jwt: jwt ?? '', user: user);
    }
  }

  @action
  Future<bool> signInWithGoogle() async {
    isLoading = true;
    errorMessage = null;
    try {
      final GoogleSignIn googleSignIn = GoogleSignIn(
        scopes: ['email', 'profile'],
      );
      final GoogleSignInAccount? googleUser = await googleSignIn.signIn();
      
      if (googleUser == null) {
        isLoading = false;
        return false;
      }

      final GoogleSignInAuthentication googleAuth = await googleUser.authentication;
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      final userCredential = await _firebaseAuth.signInWithCredential(credential);

      if (userCredential.user != null) {
        final firebaseUser = userCredential.user!;
        final userDoc = await _firestore
            .collection('users')
            .doc(firebaseUser.uid)
            .get();

        if (!userDoc.exists) {
          await _firestore.collection('users').doc(firebaseUser.uid).set({
            'name': firebaseUser.displayName ?? googleUser.displayName ?? '',
            'email': firebaseUser.email ?? googleUser.email,
            'notificationsEnabled': true,
            'createdAt': FieldValue.serverTimestamp(),
          });
        }

        await _loadUserData(firebaseUser);
      }

      isLoading = false;
      return true;
    } on FirebaseAuthException catch (e) {
      debugPrint('Firebase Auth Error - Code: ${e.code}, Message: ${e.message}');
      errorMessage = _getFirebaseErrorMessage(e.code, e.message);
      isLoading = false;
      return false;
    } catch (e, stackTrace) {
      debugPrint('Google Sign-In Error: $e');
      debugPrint('Stack Trace: $stackTrace');
      errorMessage = e.toString().replaceAll('Exception: ', '');
      isLoading = false;
      return false;
    }
  }

  @action
  Future<void> signOut() async {
    try {
      final GoogleSignIn googleSignIn = GoogleSignIn();
      await googleSignIn.signOut();
      await _firebaseAuth.signOut();
      auth = null;
    } catch (e) {
      await _firebaseAuth.signOut();
      auth = null;
    }
  }

  @action
  Future<bool> updateNotificationSettings(bool enabled) async {
    try {
      final currentAuth = auth;
      if (currentAuth == null) return false;
      
      final currentUser = currentAuth.user;
      
      await _firestore
          .collection('users')
          .doc(currentUser.id)
          .update({'notificationsEnabled': enabled});

      final updatedUser = currentUser.copyWith(notificationsEnabled: enabled);
      auth = Auth(jwt: currentAuth.jwt, user: updatedUser);
      
      return true;
    } catch (e) {
      debugPrint('Error updating notification settings: $e');
      return false;
    }
  }

  @action
  Future<bool> updateDayRange(int dayStartTime, int dayEndTime, int dailyEstimate) async {
    try {
      final currentAuth = auth;
      if (currentAuth == null) return false;
      
      final currentUser = currentAuth.user;
      
      await _firestore
          .collection('users')
          .doc(currentUser.id)
          .update({
            'dayStartTime': dayStartTime,
            'dayEndTime': dayEndTime,
            'dailyEstimate': dailyEstimate,
            'updatedAt': FieldValue.serverTimestamp(),
          });

      final updatedUser = currentUser.copyWith(
        dayStartTime: dayStartTime,
        dayEndTime: dayEndTime,
        dailyEstimate: dailyEstimate,
      );
      auth = Auth(jwt: currentAuth.jwt, user: updatedUser);
      
      return true;
    } catch (e) {
      debugPrint('Error updating day range: $e');
      return false;
    }
  }

  @computed
  bool get hasDayRangeConfigured {
    final currentUser = auth?.user;
    return currentUser?.dayStartTime != null && 
           currentUser?.dayEndTime != null && 
           currentUser?.dailyEstimate != null;
  }

  String _getFirebaseErrorMessage(String code, [String? message]) {
    switch (code) {
      case 'user-disabled':
        return 'This user account has been disabled.';
      case 'too-many-requests':
        return 'Too many requests. Please try again later.';
      case 'operation-not-allowed':
        return 'This operation is not allowed.';
      case 'network-request-failed':
        return 'Network error. Please check your connection.';
      case 'requires-recent-login':
        return 'Please log out and log in again to perform this action.';
      case 'credential-already-in-use':
        return 'This credential is already associated with another account.';
      case 'account-exists-with-different-credential':
        return 'An account already exists with the same email address but different sign-in credentials.';
      case 'quota-exceeded':
        return 'Quota exceeded. Please try again later.';
      default:
        if (message != null && message.isNotEmpty) {
          return message;
        }
        return 'An error occurred. Please try again.';
    }
  }
}
