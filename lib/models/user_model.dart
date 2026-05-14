class UserModel {

  final String uid;

  final String email;

  final String name;

  final String career;

  final String semester;

  final String enrollment;

  final String photoUrl;

  UserModel({

    required this.uid,

    required this.email,

    required this.name,

    required this.career,

    required this.semester,

    required this.enrollment,

    required this.photoUrl,
  });

  Map<String, dynamic> toMap() {

    return {

      'uid': uid,

      'email': email,

      'name': name,

      'career': career,

      'semester': semester,

      'enrollment': enrollment,

      'photoUrl': photoUrl,
    };
  }
}