import 'package:flutter/foundation.dart';
import 'package:mobx/mobx.dart';
import 'package:injectable/injectable.dart';
import 'package:firebase_auth/firebase_auth.dart' hide User;
import 'package:firebase_auth/firebase_auth.dart' as firebase_auth show User;
import 'package:cloud_firestore/cloud_firestore.dart';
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
  Future<bool> login(String email, String password) async {
    isLoading = true;
    errorMessage = null;
    try {
      final userCredential = await _firebaseAuth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );

      if (userCredential.user != null) {
        await _loadUserData(userCredential.user!);
      }

      isLoading = false;
      return true;
    } on FirebaseAuthException catch (e) {
      debugPrint('Firebase Auth Error - Code: ${e.code}, Message: ${e.message}');
      errorMessage = _getFirebaseErrorMessage(e.code, e.message);
      isLoading = false;
      return false;
    } catch (e, stackTrace) {
      debugPrint('Login Error: $e');
      debugPrint('Stack Trace: $stackTrace');
      errorMessage = e.toString().replaceAll('Exception: ', '');
      isLoading = false;
      return false;
    }
  }

  @action
  Future<bool> register(String email, String password, String name) async {
    isLoading = true;
    errorMessage = null;
    try {
      final userCredential = await _firebaseAuth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );

      if (userCredential.user != null) {
        await userCredential.user!.updateDisplayName(name.trim());

        await _firestore.collection('users').doc(userCredential.user!.uid).set({
          'name': name.trim(),
          'email': email.trim(),
          'notificationsEnabled': true,
          'createdAt': FieldValue.serverTimestamp(),
        });

        await _loadUserData(userCredential.user!);
      }

      isLoading = false;
      return true;
    } on FirebaseAuthException catch (e) {
      errorMessage = _getFirebaseErrorMessage(e.code, e.message);
      isLoading = false;
      return false;
    } catch (e) {
      errorMessage = e.toString().replaceAll('Exception: ', '');
      isLoading = false;
      return false;
    }
  }

  @action
  Future<bool> forgotPassword(String email) async {
    isLoading = true;
    errorMessage = null;
    try {
      await _firebaseAuth.sendPasswordResetEmail(email: email.trim());
      isLoading = false;
      return true;
    } on FirebaseAuthException catch (e) {
      errorMessage = _getFirebaseErrorMessage(e.code, e.message);
      isLoading = false;
      return false;
    } catch (e) {
      errorMessage = e.toString().replaceAll('Exception: ', '');
      isLoading = false;
      return false;
    }
  }

  @action
  Future<void> signOut() async {
    try {
      await _firebaseAuth.signOut();
      auth = null;
    } catch (e) {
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
      case 'user-not-found':
        return 'No user found with this email.';
      case 'wrong-password':
        return 'Wrong password provided.';
      case 'invalid-credential':
        return 'Invalid email or password.';
      case 'invalid-email':
        return 'Invalid email address.';
      case 'user-disabled':
        return 'This user account has been disabled.';
      case 'too-many-requests':
        return 'Too many requests. Please try again later.';
      case 'operation-not-allowed':
        return 'This operation is not allowed.';
      case 'email-already-in-use':
        return 'An account already exists with this email.';
      case 'weak-password':
        return 'Password is too weak.';
      case 'network-request-failed':
        return 'Network error. Please check your connection.';
      case 'requires-recent-login':
        return 'Please log out and log in again to perform this action.';
      case 'credential-already-in-use':
        return 'This credential is already associated with another account.';
      case 'invalid-verification-code':
        return 'Invalid verification code.';
      case 'invalid-verification-id':
        return 'Invalid verification ID.';
      case 'missing-verification-code':
        return 'Verification code is required.';
      case 'missing-verification-id':
        return 'Verification ID is required.';
      case 'quota-exceeded':
        return 'Quota exceeded. Please try again later.';
      default:
        if (message != null && message.isNotEmpty) {
          return message;
        }
        return 'An error occurred: $code. Please try again.';
    }
  }
}
