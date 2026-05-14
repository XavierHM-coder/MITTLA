import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/user_model.dart';
import '../services/user_service.dart';
import '../utils/app_colors.dart';
import 'dart:io';

import 'package:image_picker/image_picker.dart';

import 'package:firebase_storage/firebase_storage.dart';

import 'package:cloud_firestore/cloud_firestore.dart';

class ProfileScreen extends StatefulWidget {

  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() =>
      _ProfileScreenState();
}

class _ProfileScreenState
    extends State<ProfileScreen> {

  final UserService userService =
      UserService();

      final ImagePicker picker =
    ImagePicker();

    Future<void> pickAndUploadImage(

  String uid,

) async {

  final XFile? image =
      await picker.pickImage(

    source: ImageSource.gallery,
  );

  if (image == null) {

    return;
  }

  final ref = FirebaseStorage
      .instance
      .ref()
      .child(
        'profile_pictures/$uid.jpg',
      );

  await ref.putFile(
    File(image.path),
  );

  final downloadUrl =
      await ref.getDownloadURL();

  await FirebaseFirestore.instance
      .collection('users')
      .doc(uid)
      .update({

    'photoUrl': downloadUrl,
  });

  setState(() {});
}

  @override
  Widget build(BuildContext context) {

    final uid = FirebaseAuth
        .instance
        .currentUser!
        .uid;
        print(uid);

    return FutureBuilder<UserModel?>(

      future:
          userService.getUser(uid),

      builder: (context, snapshot) {

        print(snapshot.error);

print(snapshot.data);

        if (!snapshot.hasData) {

          return const Scaffold(

            backgroundColor:
                AppColors.background,

            body: Center(

              child:
                  CircularProgressIndicator(),
            ),
          );
        }

        final user =
            snapshot.data!;

        return Scaffold(

          backgroundColor:
              AppColors.background,

          body: SafeArea(

            child: SingleChildScrollView(

              child: Padding(

                padding:
                    const EdgeInsets.all(20),

                child: Column(

                  children: [

                    const SizedBox(height: 10),

                    GestureDetector(

  onTap: () {

    pickAndUploadImage(
      user.uid,
    );
  },

  child: CircleAvatar(

    radius: 55,

    backgroundColor:
        AppColors.primaryGreen,

    backgroundImage:
        user.photoUrl.isNotEmpty

            ? NetworkImage(
                user.photoUrl,
              )

            : null,

    child:
        user.photoUrl.isEmpty

            ? const Icon(

                Icons.person_rounded,

                size: 60,

                color: Colors.white,
              )

            : null,
  ),
),

                    const SizedBox(height: 20),

                    Text(

                      user.name,

                      style:
                          const TextStyle(

                        color:
                            AppColors.softWhite,

                        fontSize: 28,

                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 8),

                    Text(

                      user.career,

                      style:
                          const TextStyle(

                        color:
                            AppColors.subtitle,

                        fontSize: 16,
                      ),
                    ),

                    const SizedBox(height: 35),

                    buildInfoCard(

                      icon:
                          Icons.badge_rounded,

                      title:
                          "Matrícula",

                      value:
                          user.enrollment,
                    ),

                    buildInfoCard(

                      icon:
                          Icons.school_rounded,

                      title:
                          "Semestre",

                      value:
                          user.semester,
                    ),

                    buildInfoCard(

                      icon:
                          Icons.email_rounded,

                      title:
                          "Correo",

                      value:
                          user.email,
                    ),

                    buildInfoCard(

                      icon:
                          Icons.calendar_month_rounded,

                      title:
                          "Eventos registrados",

                      value:
                          "4 Eventos",
                    ),

                    const SizedBox(height: 25),

                    Container(

                      width:
                          double.infinity,

                      padding:
                          const EdgeInsets
                              .all(20),

                      decoration:
                          BoxDecoration(

                        color:
                            AppColors.card,

                        borderRadius:
                            BorderRadius.circular(
                                25),
                      ),

                      child: Column(

                        crossAxisAlignment:
                            CrossAxisAlignment
                                .start,

                        children: [

                          const Text(

                            "Actividad reciente",

                            style:
                                TextStyle(

                              color:
                                  AppColors
                                      .softWhite,

                              fontSize:
                                  20,

                              fontWeight:
                                  FontWeight
                                      .bold,
                            ),
                          ),

                          const SizedBox(
                              height: 20),

                          buildActivityTile(

                            title:
                                "Hackathon IA",

                            subtitle:
                                "Edificio B • Abril 12",

                            color:
                                Colors.greenAccent,
                          ),

                          buildActivityTile(

                            title:
                                "Torneo Futbol",

                            subtitle:
                                "Cancha Ñ • Mayo 18",

                            color:
                                Colors.orangeAccent,
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 30),

                    SizedBox(

                      width:
                          double.infinity,

                      child:
                          ElevatedButton.icon(

                        onPressed: () async {

                          await FirebaseAuth
                              .instance
                              .signOut();
                        },

                        style:
                            ElevatedButton
                                .styleFrom(

                          backgroundColor:
                              Colors.redAccent,

                          padding:
                              const EdgeInsets
                                  .symmetric(

                            vertical: 16,
                          ),

                          shape:
                              RoundedRectangleBorder(

                            borderRadius:
                                BorderRadius.circular(
                                    18),
                          ),
                        ),

                        icon: const Icon(

                          Icons.logout_rounded,
                        ),

                        label: const Text(

                          "Cerrar sesión",

                          style: TextStyle(

                            fontSize: 16,

                            fontWeight:
                                FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget buildInfoCard({

    required IconData icon,

    required String title,

    required String value,

  }) {

    return Container(

      margin:
          const EdgeInsets.only(
              bottom: 15),

      padding:
          const EdgeInsets.all(18),

      decoration: BoxDecoration(

        color:
            AppColors.card,

        borderRadius:
            BorderRadius.circular(
                22),
      ),

      child: Row(

        children: [

          Container(

            padding:
                const EdgeInsets.all(
                    14),

            decoration:
                BoxDecoration(

              color:
                  AppColors.primaryGreen,

              borderRadius:
                  BorderRadius.circular(
                      18),
            ),

            child: Icon(

              icon,

              color: Colors.white,
            ),
          ),

          const SizedBox(width: 18),

          Expanded(

            child: Column(

              crossAxisAlignment:
                  CrossAxisAlignment
                      .start,

              children: [

                Text(

                  title,

                  style:
                      const TextStyle(

                    color:
                        AppColors.subtitle,

                    fontSize: 14,
                  ),
                ),

                const SizedBox(height: 5),

                Text(

                  value,

                  style:
                      const TextStyle(

                    color:
                        AppColors.softWhite,

                    fontSize: 18,

                    fontWeight:
                        FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildActivityTile({

    required String title,

    required String subtitle,

    required Color color,

  }) {

    return Container(

      margin:
          const EdgeInsets.only(
              bottom: 15),

      child: Row(

        children: [

          Container(

            width: 12,

            height: 50,

            decoration:
                BoxDecoration(

              color: color,

              borderRadius:
                  BorderRadius.circular(
                      10),
            ),
          ),

          const SizedBox(width: 15),

          Expanded(

            child: Column(

              crossAxisAlignment:
                  CrossAxisAlignment
                      .start,

              children: [

                Text(

                  title,

                  style:
                      const TextStyle(

                    color:
                        AppColors.softWhite,

                    fontSize: 18,

                    fontWeight:
                        FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 5),

                Text(

                  subtitle,

                  style:
                      const TextStyle(

                    color:
                        AppColors.subtitle,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}