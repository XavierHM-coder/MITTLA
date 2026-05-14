import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/user_model.dart';

class UserService {

  final FirebaseFirestore _firestore =
      FirebaseFirestore.instance;

  Future<UserModel?> getUser(

    String uid,

  ) async {

    final doc = await _firestore

        .collection('users')

        .doc(uid)

        .get();

    if (!doc.exists) {

      return null;
    }

    final data = doc.data()!;

    return UserModel(

      uid: data['uid'] ?? '',

      email: data['email'] ?? '',

      name: data['name'] ?? '',

      career: data['career'] ?? '',

      semester:
          data['semester'] ?? '',

      enrollment:
          data['enrollment'] ?? '',

      photoUrl:
          data['photoUrl'] ?? '',
    );
  }
}