import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class UserService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  String? get _uid => _auth.currentUser?.uid;

  CollectionReference get _usersCollection => _firestore.collection('users');

  Future<void> saveUserData({
    required String displayName,
    required String email,
    String? phoneNumber,
    String? photoURL,
  }) async {
    if (_uid == null) return;
    await _usersCollection.doc(_uid).set({
      'displayName': displayName,
      'email': email,
      'phoneNumber': phoneNumber ?? '',
      'photoURL': photoURL ?? '',
      'uid': _uid,
      'createdAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }

  Future<void> updateUserData(Map<String, dynamic> data) async {
    if (_uid == null) return;
    data['updatedAt'] = FieldValue.serverTimestamp();
    await _usersCollection.doc(_uid).update(data);
  }

  Future<Map<String, dynamic>?> getUserData() async {
    if (_uid == null) return null;
    final doc = await _usersCollection.doc(_uid).get();
    if (doc.exists) {
      return doc.data() as Map<String, dynamic>;
    }
    return null;
  }

  Stream<DocumentSnapshot> get userDataStream {
    if (_uid == null) {
      return const Stream.empty();
    }
    return _usersCollection.doc(_uid).snapshots();
  }
}
