import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/user_model.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  User? get currentUser => _auth.currentUser;

  // ================= REGISTER =================
  Future<UserModel?> register({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final credential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      final user = credential.user;

      if (user == null) {
        return null;
      }

      // حفظ الاسم في Firebase Authentication
      await user.updateDisplayName(name);

      // تحديث بيانات المستخدم
      await user.reload();

      final userModel = UserModel(id: user.uid, name: name, email: email);

      // حفظ بيانات المستخدم في Firestore
      await _firestore
          .collection("users")
          .doc(user.uid)
          .set(userModel.toJson());

      return userModel;
    } on FirebaseAuthException catch (e) {
      throw Exception(e.message ?? "Register failed");
    }
  }

  // ================= LOGIN =================
  Future<UserModel?> login({
    required String email,
    required String password,
  }) async {
    try {
      final credential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      final user = credential.user;

      if (user == null) {
        return null;
      }

      final doc = await _firestore.collection("users").doc(user.uid).get();

      if (doc.exists && doc.data() != null) {
        final userModel = UserModel.fromJson(doc.data()!);

        // تحديث displayName لو الاسم موجود في Firestore
        if (userModel.name.trim().isNotEmpty &&
            user.displayName != userModel.name) {
          await user.updateDisplayName(userModel.name);
          await user.reload();
        }

        return userModel;
      }

      return UserModel(
        id: user.uid,
        name: user.displayName ?? "",
        email: email,
      );
    } on FirebaseAuthException catch (e) {
      throw Exception(e.message ?? "Login failed");
    }
  }

  // ================= LOGOUT =================
  Future<void> logout() async {
    await _auth.signOut();
  }

  // ================= GET USER DATA =================
  Future<UserModel?> getUserData() async {
    final user = _auth.currentUser;

    if (user == null) {
      return null;
    }

    final doc = await _firestore.collection("users").doc(user.uid).get();

    if (doc.exists && doc.data() != null) {
      return UserModel.fromJson(doc.data()!);
    }

    return null;
  }
}
