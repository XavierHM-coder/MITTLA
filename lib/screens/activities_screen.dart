import 'package:flutter/material.dart';

import '../utils/app_colors.dart';
import '../models/activity_model.dart';
import '../services/activity_service.dart';

class ActivitiesScreen extends StatelessWidget {

  ActivitiesScreen({super.key});

  final ActivityService activityService =
      ActivityService();

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor:
          AppColors.background,

      body: SafeArea(

        child: Column(

          children: [

            Padding(

              padding:
                  const EdgeInsets.symmetric(

                horizontal: 20,

                vertical: 15,
              ),

              child: Row(

                mainAxisAlignment:
                    MainAxisAlignment
                        .spaceBetween,

                children: [

                  const Text(

                    "Mapa del Campus",

                    style: TextStyle(

                      color:
                          AppColors.softWhite,

                      fontSize: 28,

                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),

                  Container(

                    padding:
                        const EdgeInsets
                            .all(12),

                    decoration:
                        BoxDecoration(

                      color:
                          AppColors.card,

                      borderRadius:
                          BorderRadius
                              .circular(18),
                    ),

                    child: const Icon(

                      Icons
                          .filter_alt_rounded,

                      color:
                          AppColors
                              .softWhite,
                    ),
                  ),
                ],
              ),
            ),

            Expanded(

              flex: 7,

              child: Padding(

                padding:
                    const EdgeInsets.symmetric(

                  horizontal: 15,
                ),

                child: ClipRRect(

                  borderRadius:
                      BorderRadius.circular(
                          30),

                  child: LayoutBuilder(

                    builder:
                        (context, constraints) {

                      const double mapWidth =
                          1200;

                      const double mapHeight =
                          1200;

                      return InteractiveViewer(

                        minScale: 1,

                        maxScale: 5,

                        child: GestureDetector(

                          onTapDown:
                              (details) {

                            final dx =
                                details
                                        .localPosition
                                        .dx /
                                    mapWidth;

                            final dy =
                                details
                                        .localPosition
                                        .dy /
                                    mapHeight;

                            showDialog(

                              context:
                                  context,

                              builder:
                                  (context) {

                                return AlertDialog(

                                  backgroundColor:
                                      AppColors
                                          .card,

                                  title:
                                      const Text(

                                    "Coordenadas",

                                    style:
                                        TextStyle(

                                      color:
                                          AppColors
                                              .softWhite,
                                    ),
                                  ),

                                  content:
                                      Text(

                                    "x: ${dx.toStringAsFixed(2)}\n"
                                    "y: ${dy.toStringAsFixed(2)}",

                                    style:
                                        const TextStyle(

                                      color:
                                          AppColors
                                              .softWhite,

                                      fontSize:
                                          18,
                                    ),
                                  ),

                                  actions: [

                                    TextButton(

                                      onPressed:
                                          () {

                                        Navigator.pop(
                                            context);
                                      },

                                      child:
                                          const Text(

                                        "OK",

                                        style:
                                            TextStyle(

                                          color:
                                              AppColors
                                                  .primaryGreen,
                                        ),
                                      ),
                                    ),
                                  ],
                                );
                              },
                            );
                          },

                          child: SizedBox(

                            width: 1200,

                            height: 1200,

                            child: Stack(

                              children: [

                                SizedBox(

                                  width: 1200,

                                  height: 1200,

                                  child:
                                      Image.asset(

                                    "assets/images/campus_map.png",

                                    fit:
                                        BoxFit.contain,
                                  ),
                                ),

                                StreamBuilder<
                                        List<
                                            ActivityModel>>(

                                  stream:
                                      activityService
                                          .getActivities(),

                                  builder:
                                      (context,
                                          snapshot) {

                                    if (!snapshot
                                        .hasData) {

                                      return const SizedBox();
                                    }

                                    final activities =
                                        snapshot
                                            .data!;

                                    return Stack(

                                      children:
                                          activities
                                              .map(

                                        (activity) {

                                          Color pinColor =
                                              Colors
                                                  .greenAccent;

                                          if (activity
                                                  .category ==
                                              "sports") {

                                            pinColor =
                                                Colors
                                                    .orangeAccent;
                                          }

                                          if (activity
                                                  .category ==
                                              "cultural") {

                                            pinColor =
                                                Colors
                                                    .cyanAccent;
                                          }

                                          return buildResponsivePin(

                                            context,

                                            x:
                                                activity
                                                    .x,

                                            y:
                                                activity
                                                    .y,

                                            mapWidth:
                                                1200,

                                            mapHeight:
                                                1200,

                                            title:
                                                activity
                                                    .title,

                                            location:
                                                activity
                                                    .location,

                                            color:
                                                pinColor,
                                          );

                                        },
                                      ).toList(),
                                    );
                                  },
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),

            const SizedBox(height: 15),

            Expanded(

              flex: 3,

              child: Container(

                width: double.infinity,

                padding:
                    const EdgeInsets.all(
                        16),

                decoration:
                    const BoxDecoration(

                  color: AppColors.card,

                  borderRadius:
                      BorderRadius.vertical(

                    top:
                        Radius.circular(
                            35),
                  ),
                ),

                child:
                    SingleChildScrollView(

                  child: Column(

                    crossAxisAlignment:
                        CrossAxisAlignment
                            .start,

                    children: [

                      const Text(

                        "Próximas actividades",

                        style: TextStyle(

                          color:
                              AppColors
                                  .softWhite,

                          fontSize: 22,

                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),

                      const SizedBox(
                          height: 15),

                      StreamBuilder<List<ActivityModel>>(

  stream:
      activityService.getActivities(),

  builder: (context, snapshot) {

    if (!snapshot.hasData) {

      return const Center(

        child: CircularProgressIndicator(),
      );
    }

    final activities =
        snapshot.data!;

    return Column(

      children:
          activities.map(

        (activity) {

          Color cardColor =
              Colors.greenAccent;

          if (activity.category ==
              "sports") {

            cardColor =
                Colors.orangeAccent;
          }

          if (activity.category ==
              "cultural") {

            cardColor =
                Colors.cyanAccent;
          }

          return Padding(

            padding:
                const EdgeInsets.only(

              bottom: 10,
            ),

            child: buildActivityCard(

              color: cardColor,

              title:
                  activity.title,

              subtitle:
                  "${activity.month} • ${activity.location}",
            ),
          );
        },
      ).toList(),
    );
  },
),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildResponsivePin(

    BuildContext context, {

    required double x,

    required double y,

    required double mapWidth,

    required double mapHeight,

    required String title,

    required String location,

    required Color color,

  }) {

    return Positioned(

      left:
          (mapWidth * x) - 24,

      top:
          (mapHeight * y) - 48,

      child: GestureDetector(

        onTap: () {

          showModalBottomSheet(

            context: context,

            backgroundColor:
                AppColors.card,

            shape:
                const RoundedRectangleBorder(

              borderRadius:
                  BorderRadius.vertical(

                top:
                    Radius.circular(
                        30),
              ),
            ),

            builder: (context) {

              return Padding(

                padding:
                    const EdgeInsets.all(
                        25),

                child: Column(

                  mainAxisSize:
                      MainAxisSize.min,

                  crossAxisAlignment:
                      CrossAxisAlignment
                          .start,

                  children: [

                    Text(

                      title,

                      style:
                          const TextStyle(

                        color:
                            AppColors
                                .softWhite,

                        fontSize:
                            28,

                        fontWeight:
                            FontWeight
                                .bold,
                      ),
                    ),

                    const SizedBox(
                        height: 15),

                    Row(

                      children: [

                        const Icon(

                          Icons
                              .location_on_rounded,

                          color:
                              AppColors
                                  .primaryGreen,
                        ),

                        const SizedBox(
                            width: 8),

                        Text(

                          location,

                          style:
                              const TextStyle(

                            color:
                                AppColors
                                    .subtitle,

                            fontSize:
                                16,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(
                        height: 20),

                    const Text(

                      "Actividad disponible dentro del campus MITTLA.",

                      style: TextStyle(

                        color:
                            AppColors
                                .softWhite,

                        fontSize: 16,
                      ),
                    ),

                    const SizedBox(
                        height: 30),

                    SizedBox(

                      width:
                          double.infinity,

                      child:
                          ElevatedButton(

                        onPressed:
                            () {},

                        style:
                            ElevatedButton
                                .styleFrom(

                          backgroundColor:
                              AppColors
                                  .primaryGreen,

                          padding:
                              const EdgeInsets
                                  .symmetric(

                            vertical:
                                16,
                          ),

                          shape:
                              RoundedRectangleBorder(

                            borderRadius:
                                BorderRadius
                                    .circular(
                                        18),
                          ),
                        ),

                        child:
                            const Text(

                          "Ver información",

                          style:
                              TextStyle(

                            fontWeight:
                                FontWeight
                                    .bold,

                            fontSize:
                                16,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },

        child: Container(

          padding:
              const EdgeInsets.all(
                  10),

          decoration: BoxDecoration(

            color: color,

            shape: BoxShape.circle,

            boxShadow: [

              BoxShadow(

                color:
                    color.withOpacity(
                        0.5),

                blurRadius: 20,
              ),
            ],
          ),

          child: const Icon(

            Icons.location_on,

            color: Colors.black,

            size: 28,
          ),
        ),
      ),
    );
  }

  Widget buildActivityCard({

    required Color color,

    required String title,

    required String subtitle,

  }) {

    return Container(

      padding:
          const EdgeInsets.all(12),

      decoration: BoxDecoration(

        color:
            AppColors.background,

        borderRadius:
            BorderRadius.circular(
                20),
      ),

      child: Row(

        children: [

          Container(

            width: 14,

            height: 14,

            decoration:
                BoxDecoration(

              color: color,

              shape:
                  BoxShape.circle,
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
                        AppColors
                            .softWhite,

                    fontSize: 17,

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
                        AppColors
                            .subtitle,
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