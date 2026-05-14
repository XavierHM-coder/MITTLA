import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/activity_model.dart';

class ActivityService {

  final FirebaseFirestore _firestore =
      FirebaseFirestore.instance;

  Stream<List<ActivityModel>>
      getActivities() {

    return _firestore

        .collection('activities')

        .snapshots()

        .map((snapshot) {

      return snapshot.docs.map((doc) {

        return ActivityModel.fromMap(

          doc.data(),

          doc.id,
        );
      }).toList();
    });
  }
}