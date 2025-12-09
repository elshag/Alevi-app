import 'package:mobx/mobx.dart';
import 'package:injectable/injectable.dart';
import 'package:firebase_auth/firebase_auth.dart' hide User;
import 'package:firebase_auth/firebase_auth.dart' as firebase_auth show User;
import 'package:cloud_firestore/cloud_firestore.dart';
import '../entities/auth.dart';

part 'auth_store.g.dart';

@singleton
class AuthStore = _AuthStore with _$AuthStore;

abstract class _AuthStore with Store {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  _AuthStore();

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

  Future<void> _loadUserData(firebase_auth.User firebaseUser) async {
    try {
      final userDoc = await _firestore
          .collection('users')
          .doc(firebaseUser.uid)
          .get();
      final userData = userDoc.data();

      final user = User(
        id: firebaseUser.uid,
        email: firebaseUser.email,
        name: userData?['name'] as String? ?? firebaseUser.displayName,
      );

      auth = Auth(jwt: await firebaseUser.getIdToken() ?? '', user: user);
    } catch (e) {
      final user = User(
        id: firebaseUser.uid,
        email: firebaseUser.email,
        name: firebaseUser.displayName,
      );

      auth = Auth(jwt: await firebaseUser.getIdToken() ?? '', user: user);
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
      errorMessage = _getFirebaseErrorMessage(e.code);
      isLoading = false;
      return false;
    } catch (e) {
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
          'createdAt': FieldValue.serverTimestamp(),
        });

        await _loadUserData(userCredential.user!);
      }

      isLoading = false;
      return true;
    } on FirebaseAuthException catch (e) {
      errorMessage = _getFirebaseErrorMessage(e.code);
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
      errorMessage = _getFirebaseErrorMessage(e.code);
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

  String _getFirebaseErrorMessage(String code) {
    switch (code) {
      case 'user-not-found':
        return 'No user found with this email.';
      case 'wrong-password':
        return 'Wrong password provided.';
      case 'email-already-in-use':
        return 'An account already exists with this email.';
      case 'weak-password':
        return 'Password is too weak.';
      case 'invalid-email':
        return 'Invalid email address.';
      case 'user-disabled':
        return 'This user account has been disabled.';
      case 'too-many-requests':
        return 'Too many requests. Please try again later.';
      case 'operation-not-allowed':
        return 'This operation is not allowed.';
      default:
        return 'An error occurred. Please try again.';
    }
  }
}
