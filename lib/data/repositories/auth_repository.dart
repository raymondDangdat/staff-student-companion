import 'package:firebase_auth/firebase_auth.dart' as firebase_auth;
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/models/user.dart';
import '../../domain/models/user_type.dart';

class AuthRepository {
  final firebase_auth.FirebaseAuth _auth = firebase_auth.FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Stream<User?> get authStateChanges => _auth.authStateChanges().asyncMap(
        (firebaseUser) => firebaseUser != null ? _userFromFirebase(firebaseUser) : null,
      );

  Future<User?> getCurrentUser() async {
    final firebaseUser = _auth.currentUser;
    if (firebaseUser == null) return null;
    return await _userFromFirebase(firebaseUser);
  }

  Future<User?> _userFromFirebase(firebase_auth.User firebaseUser) async {
    try {
      final userDoc = await _firestore.collection('users').doc(firebaseUser.uid).get();
      if (userDoc.exists) {
        final data = userDoc.data()!;
        return User(
          id: firebaseUser.uid,
          email: firebaseUser.email ?? '',
          name: data['name'] as String? ?? firebaseUser.displayName ?? 'User',
          userType: UserType.values.firstWhere(
            (type) => type.toString().split('.').last == data['userType'],
            orElse: () => UserType.student,
          ),
        );
      }
      // If user document doesn't exist, create a default one
      return User(
        id: firebaseUser.uid,
        email: firebaseUser.email ?? '',
        name: firebaseUser.displayName ?? 'User',
        userType: UserType.student,
      );
    } catch (e) {
      // Fallback if Firestore read fails
      return User(
        id: firebaseUser.uid,
        email: firebaseUser.email ?? '',
        name: firebaseUser.displayName ?? 'User',
        userType: UserType.student,
      );
    }
  }

  Future<User?> signInWithEmailAndPassword(
    String email,
    String password,
    UserType userType,
  ) async {
    try {
      final userCredential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      if (userCredential.user != null) {
        // Verify user type matches
        final userDoc = await _firestore.collection('users').doc(userCredential.user!.uid).get();
        if (userDoc.exists) {
          final data = userDoc.data()!;
          final storedUserType = UserType.values.firstWhere(
            (type) => type.toString().split('.').last == data['userType'],
            orElse: () => UserType.student,
          );
          
          if (storedUserType != userType) {
            await _auth.signOut();
            throw Exception('User type mismatch. Please select the correct user type.');
          }
        } else {
          // Create user document if it doesn't exist
          await _firestore.collection('users').doc(userCredential.user!.uid).set({
            'name': userCredential.user!.displayName ?? email.split('@').first,
            'email': email,
            'userType': userType.toString().split('.').last,
            'createdAt': FieldValue.serverTimestamp(),
          });
        }

        return await _userFromFirebase(userCredential.user!);
      }
      return null;
    } on firebase_auth.FirebaseAuthException catch (e) {
      throw _handleAuthException(e);
    } catch (e) {
      throw Exception('An error occurred during sign in: ${e.toString()}');
    }
  }

  Future<User?> signUpWithEmailAndPassword(
    String email,
    String password,
    String name,
    UserType userType,
  ) async {
    try {
      final userCredential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      if (userCredential.user != null) {
        // Update display name
        await userCredential.user!.updateDisplayName(name);

        // Create user document in Firestore
        await _firestore.collection('users').doc(userCredential.user!.uid).set({
          'name': name,
          'email': email,
          'userType': userType.toString().split('.').last,
          'createdAt': FieldValue.serverTimestamp(),
        });

        return await _userFromFirebase(userCredential.user!);
      }
      return null;
    } on firebase_auth.FirebaseAuthException catch (e) {
      throw _handleAuthException(e);
    } catch (e) {
      throw Exception('An error occurred during sign up: ${e.toString()}');
    }
  }

  Future<void> signOut() async {
    await _auth.signOut();
  }

  Future<void> updateUserProfile({
    String? name,
    UserType? userType,
  }) async {
    final currentUser = _auth.currentUser;
    if (currentUser == null) return;

    if (name != null) {
      await currentUser.updateDisplayName(name);
    }

    final updateData = <String, dynamic>{};
    if (name != null) updateData['name'] = name;
    if (userType != null) {
      updateData['userType'] = userType.toString().split('.').last;
    }

    if (updateData.isNotEmpty) {
      await _firestore.collection('users').doc(currentUser.uid).update(updateData);
    }
  }

  String _handleAuthException(firebase_auth.FirebaseAuthException e) {
    switch (e.code) {
      case 'user-not-found':
        return 'No user found with this email.';
      case 'wrong-password':
        return 'Wrong password provided.';
      case 'email-already-in-use':
        return 'An account already exists with this email.';
      case 'weak-password':
        return 'The password provided is too weak.';
      case 'invalid-email':
        return 'The email address is invalid.';
      case 'user-disabled':
        return 'This user account has been disabled.';
      case 'too-many-requests':
        return 'Too many requests. Please try again later.';
      case 'operation-not-allowed':
        return 'This operation is not allowed.';
      default:
        return 'An authentication error occurred: ${e.message}';
    }
  }
}

