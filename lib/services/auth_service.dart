import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/user_model.dart';

class AuthService {

  final FirebaseAuth _auth =
      FirebaseAuth.instance;

  final FirebaseFirestore _firestore =
      FirebaseFirestore.instance;

  Future<String?> login({

    required String email,
    required String password,

  }) async {

    try {

      String cleanEmail =
          email.trim().toLowerCase();

      if (!cleanEmail.endsWith(
          "@tlalnepantla.tecnm.mx")) {

        return "USA TU CORREO INSTITUCIONAL";
      }

      await _auth
          .signInWithEmailAndPassword(

        email: cleanEmail,

        password: password,
      );

      return null;

    } on FirebaseAuthException catch (e) {

      return e.message;
    }
  }

  Future<String?> register({

    required String email,
    required String password,

    required String name,

    required String career,

    required String semester,

    required String enrollment,

  }) async {

    try {

      String cleanEmail =
          email.trim().toLowerCase();

      if (!cleanEmail.endsWith(
          "@tlalnepantla.tecnm.mx")) {

        return "USA TU CORREO INSTITUCIONAL";
      }

      UserCredential userCredential =

          await _auth
              .createUserWithEmailAndPassword(

        email: cleanEmail,

        password: password,
      );

      UserModel user = UserModel(

        uid: userCredential.user!.uid,

        email: cleanEmail,

        name: name,

        career: career,

        semester: semester,

        enrollment: enrollment,

        photoUrl: '',
      );

      await _firestore

          .collection('users')

          .doc(user.uid)

          .set(user.toMap());

      return null;

    } on FirebaseAuthException catch (e) {

      return e.message;

    } catch (e) {

      print(e);

      return e.toString();
    }
  }
}