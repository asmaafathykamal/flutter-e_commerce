import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final FirebaseFirestore _firestore =
      FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> collection(
    String path,
  ) {
    return _firestore.collection(path);
  }

  Future<void> setData({
    required String collection,
    required String doc,
    required Map<String, dynamic> data,
  }) async {
    await _firestore
        .collection(collection)
        .doc(doc)
        .set(data);
  }

  Future<void> updateData({
    required String collection,
    required String doc,
    required Map<String, dynamic> data,
  }) async {
    await _firestore
        .collection(collection)
        .doc(doc)
        .update(data);
  }

  Future<void> deleteData({
    required String collection,
    required String doc,
  }) async {
    await _firestore
        .collection(collection)
        .doc(doc)
        .delete();
  }

  Future<DocumentSnapshot<Map<String, dynamic>>> getDocument({
    required String collection,
    required String doc,
  }) async {
    return await _firestore
        .collection(collection)
        .doc(doc)
        .get();
  }
}