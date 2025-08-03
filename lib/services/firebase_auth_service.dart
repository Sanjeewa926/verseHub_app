import 'dart:io';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';

class FirebaseAuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseStorage _storage = FirebaseStorage.instance;

  /// Register new user with email/password, roles, full name & optional profile image
  Future<String> registerWithEmail({
    required String fullName,
    required String email,
    required String password,
    required List<String> roles,
    File? profileImage,
  }) async {
    try {
      UserCredential userCredential = await _auth
          .createUserWithEmailAndPassword(email: email, password: password);

      String? profileImageUrl;

      if (profileImage != null) {
        final storageRef = _storage
            .ref()
            .child('profile_images/${userCredential.user!.uid}.jpg');
        final uploadTask = await storageRef.putFile(profileImage);
        profileImageUrl = await uploadTask.ref.getDownloadURL();
      }

      await _firestore.collection('users').doc(userCredential.user!.uid).set({
        'fullName': fullName,
        'email': email,
        'roles': roles,
        'profileImageUrl': profileImageUrl ?? '',
        'createdAt': FieldValue.serverTimestamp(),
      });

      return 'success';
    } on FirebaseAuthException catch (e) {
      if (e.code == 'email-already-in-use') {
        return 'Email is already registered.';
      } else if (e.code == 'weak-password') {
        return 'Password is too weak.';
      } else {
        return e.message ?? 'Registration failed.';
      }
    } catch (e) {
      return 'Error: ${e.toString()}';
    }
  }

  /// Send password reset email
  Future<String> sendPasswordResetEmail(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email);
      return 'Password reset email sent.';
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        return 'No user found with this email.';
      } else {
        return e.message ?? 'Failed to send reset email.';
      }
    } catch (e) {
      return 'Error: ${e.toString()}';
    }
  }
}
