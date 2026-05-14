import 'package:flutter/material.dart';

import '../models/activity_model.dart';
import '../services/activity_service.dart';
import '../utils/app_colors.dart';

class CalendarScreen extends StatefulWidget {

  const CalendarScreen({super.key});

  @override
  State<CalendarScreen> createState() =>
      _CalendarScreenState();
}

class _CalendarScreenState
    extends State<CalendarScreen> {

  final ActivityService activityService =
      ActivityService();

  final List<String> months = [

    "Enero",
    "Febrero",
    "Marzo",
    "Abril",
    "Mayo",
    "Junio",
    "Julio",
    "Agosto",
    "Septiembre",
    "Octubre",
    "Noviembre",
    "Diciembre",
  ];

  int currentMonth =
      DateTime.now().month - 1;

  int selectedDay = 1;

  @override
  Widget build(BuildContext context) {

    return StreamBuilder<List<ActivityModel>>(

      stream:
          activityService.getActivities(),

      builder: (context, snapshot) {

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

        final activities =
            snapshot.data!;

        final selectedEvents =
            activities.where((activity) {

          return activity.day ==
                  selectedDay &&

              activity.month ==
                  months[currentMonth];

        }).toList();

        return Scaffold(

          backgroundColor:
              AppColors.background,

          body: SafeArea(

            child: Padding(

              padding:
                  const EdgeInsets.all(20),

              child: Column(

                crossAxisAlignment:
                    CrossAxisAlignment
                        .start,

                children: [

                  const Text(

                    "Calendario",

                    style: TextStyle(

                      color:
                          AppColors.softWhite,

                      fontSize: 32,

                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Row(

                    mainAxisAlignment:
                        MainAxisAlignment
                            .spaceBetween,

                    children: [

                      IconButton(

                        onPressed: () {

                          setState(() {

                            if (currentMonth > 0) {

                              currentMonth--;
                            }
                          });
                        },

                        icon: const Icon(

                          Icons.arrow_back_ios,

                          color:
                              AppColors.softWhite,
                        ),
                      ),

                      Text(

                        "${months[currentMonth]} 2026",

                        style:
                            const TextStyle(

                          color:
                              AppColors.subtitle,

                          fontSize: 18,
                        ),
                      ),

                      IconButton(

                        onPressed: () {

                          setState(() {

                            if (currentMonth < 11) {

                              currentMonth++;
                            }
                          });
                        },

                        icon: const Icon(

                          Icons.arrow_forward_ios,

                          color:
                              AppColors.softWhite,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 30),

                  GridView.builder(

                    shrinkWrap: true,

                    physics:
                        const NeverScrollableScrollPhysics(),

                    itemCount: 30,

                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(

                      crossAxisCount: 7,

                      crossAxisSpacing: 10,

                      mainAxisSpacing: 10,
                    ),

                    itemBuilder:
                        (context, index) {

                      final day =
                          index + 1;

                      final hasEvent =
                          activities.any(

                        (activity) {

                          return activity.day ==
                                      day &&

                                  activity.month ==
                                      months[currentMonth];
                        },
                      );

                      final isSelected =
                          selectedDay ==
                              day;

                      return GestureDetector(

                        onTap: () {

                          setState(() {

                            selectedDay =
                                day;
                          });
                        },

                        child:
                            AnimatedContainer(

                          duration:
                              const Duration(
                                  milliseconds:
                                      250),

                          decoration:
                              BoxDecoration(

                            color:
                                isSelected

                                    ? AppColors
                                        .primaryGreen

                                    : AppColors
                                        .card,

                            borderRadius:
                                BorderRadius
                                    .circular(
                                        18),
                          ),

                          child: Column(

                            mainAxisAlignment:
                                MainAxisAlignment
                                    .center,

                            children: [

                              Text(

                                "$day",

                                style:
                                    TextStyle(

                                  color:
                                      isSelected

                                          ? Colors
                                              .black

                                          : AppColors
                                              .softWhite,

                                  fontWeight:
                                      FontWeight
                                          .bold,
                                ),
                              ),

                              const SizedBox(
                                  height: 5),

                              if (hasEvent)

                                Container(

                                  width: 8,

                                  height: 8,

                                  decoration:
                                      const BoxDecoration(

                                    color:
                                        Colors.greenAccent,

                                    shape:
                                        BoxShape.circle,
                                  ),
                                ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 30),

                  const Text(

                    "Eventos del día",

                    style: TextStyle(

                      color:
                          AppColors.softWhite,

                      fontSize: 24,

                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 20),

                  Expanded(

                    child:
                        selectedEvents.isEmpty

                            ? const Center(

                                child: Text(

                                  "No hay eventos este día.",

                                  style:
                                      TextStyle(

                                    color:
                                        AppColors.subtitle,

                                    fontSize:
                                        16,
                                  ),
                                ),
                              )

                            : ListView.builder(

                                itemCount:
                                    selectedEvents.length,

                                itemBuilder:
                                    (context, index) {

                                  final event =
                                      selectedEvents[index];

                                  return buildEventCard(

                                    color:
                                        event.category ==
                                                "sports"

                                            ? Colors.orangeAccent

                                            : event.category ==
                                                    "cultural"

                                                ? Colors.cyanAccent

                                                : Colors.greenAccent,

                                    title:
                                        event.title,

                                    location:
                                        event.location,
                                  );
                                },
                              ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget buildEventCard({

    required Color color,

    required String title,

    required String location,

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

            width: 14,

            height: 60,

            decoration:
                BoxDecoration(

              color: color,

              borderRadius:
                  BorderRadius.circular(
                      10),
            ),
          ),

          const SizedBox(width: 18),

          Expanded(

            child: Column(

              crossAxisAlignment:
                  CrossAxisAlignment.start,

              children: [

                Text(

                  title,

                  style:
                      const TextStyle(

                    color:
                        AppColors.softWhite,

                    fontSize: 20,

                    fontWeight:
                        FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                Row(

                  children: [

                    const Icon(

                      Icons.location_on_rounded,

                      color:
                          AppColors.primaryGreen,

                      size: 18,
                    ),

                    const SizedBox(width: 5),

                    Text(

                      location,

                      style:
                          const TextStyle(

                        color:
                            AppColors.subtitle,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}