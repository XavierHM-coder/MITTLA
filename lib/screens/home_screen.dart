import 'package:flutter/material.dart';

import '../utils/app_colors.dart';
import 'activities_screen.dart';
import 'calendar_screen.dart';
import 'profile_screen.dart';

class HomeScreen extends StatefulWidget {

  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() =>
      _HomeScreenState();
}

class _HomeScreenState
    extends State<HomeScreen> {

  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {

    final List<Widget> pages = [

      HomePage(

        onNavigate: (index) {

          setState(() {

            currentIndex = index;
          });
        },
      ),

       ActivitiesScreen(),

      const CalendarScreen(),

      const ProfileScreen(),
    ];

    return Scaffold(

      backgroundColor:
          AppColors.background,

      body: pages[currentIndex],

      bottomNavigationBar: Container(

        margin: const EdgeInsets.all(20),

        decoration: BoxDecoration(

          color: AppColors.card,

          borderRadius:
              BorderRadius.circular(30),

          boxShadow: [

            BoxShadow(

              color:
                  Colors.black.withOpacity(
                      0.25),

              blurRadius: 20,

              offset: const Offset(0, 10),
            ),
          ],
        ),

        child: ClipRRect(

          borderRadius:
              BorderRadius.circular(30),

          child: BottomNavigationBar(

            currentIndex: currentIndex,

            onTap: (index) {

              setState(() {

                currentIndex = index;
              });
            },

            backgroundColor:
                AppColors.card,

            selectedItemColor:
                AppColors.primaryGreen,

            unselectedItemColor:
                Colors.white38,

            type:
                BottomNavigationBarType.fixed,

            elevation: 0,

            items: const [

              BottomNavigationBarItem(

                icon:
                    Icon(Icons.home_rounded),

                label: 'Inicio',
              ),

              BottomNavigationBarItem(

                icon: Icon(
                    Icons.location_on_rounded),

                label: 'Actividades',
              ),

              BottomNavigationBarItem(

                icon: Icon(
                    Icons.calendar_month_rounded),

                label: 'Calendario',
              ),

              BottomNavigationBarItem(

                icon:
                    Icon(Icons.person_rounded),

                label: 'Perfil',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class HomePage extends StatelessWidget {

  final Function(int) onNavigate;

  const HomePage({

    super.key,

    required this.onNavigate,
  });

  @override
  Widget build(BuildContext context) {

    return SafeArea(

      child: SingleChildScrollView(

        child: Padding(

          padding:
              const EdgeInsets.all(20),

          child: Column(

            crossAxisAlignment:
                CrossAxisAlignment.start,

            children: [

              Row(

  children: [

    Expanded(

      child: Column(

        crossAxisAlignment:
            CrossAxisAlignment
                .start,

        children: [

          const Text(

            "Hola 👋",

            style: TextStyle(

              color:
                  AppColors.subtitle,

              fontSize: 16,
            ),
          ),

          const SizedBox(height: 5),

          const Text(

            "Bienvenido\na MITTLA",

            maxLines: 2,

            overflow:
                TextOverflow.ellipsis,

            style: TextStyle(

              fontSize: 30,

              fontWeight:
                  FontWeight.bold,

              color:
                  AppColors.softWhite,
            ),
          ),
        ],
      ),
    ),

    const SizedBox(width: 15),

    GestureDetector(

  onTap: () {

    ScaffoldMessenger.of(context)
        .showSnackBar(

      const SnackBar(

        content: Text(
          "Notificaciones próximamente 🔔",
        ),
      ),
    );
  },

  child: Container(

    padding:
        const EdgeInsets.all(10),

    decoration: BoxDecoration(

      color:
          AppColors.card,

      borderRadius:
          BorderRadius.circular(
              15),
    ),

    child: const Icon(

      Icons
          .notifications_none_rounded,

      color:
          AppColors.softWhite,
    ),
  ),
),

    const SizedBox(width: 12),

    const CircleAvatar(

  radius: 24,

  backgroundColor:
      AppColors.primaryGreen,

  child: Icon(

    Icons.person,

    color: Colors.white,
  ),
),
  ],
),

              const SizedBox(height: 30),

              Container(

                width: double.infinity,

                padding:
                    const EdgeInsets.all(
                        25),

                decoration: BoxDecoration(

                  gradient:
                      const LinearGradient(

                    colors: [

                      AppColors.primaryGreen,

                      AppColors.tealGreen,
                    ],

                    begin: Alignment.topLeft,

                    end:
                        Alignment.bottomRight,
                  ),

                  borderRadius:
                      BorderRadius.circular(
                          30),

                  boxShadow: [

                    BoxShadow(

                      color: AppColors
                          .primaryGreen
                          .withOpacity(0.35),

                      blurRadius: 25,

                      offset:
                          const Offset(0, 10),
                    ),
                  ],
                ),

                child: Column(

                  crossAxisAlignment:
                      CrossAxisAlignment
                          .start,

                  children: [

                    Container(

                      padding:
                          const EdgeInsets
                              .symmetric(

                        horizontal: 12,

                        vertical: 6,
                      ),

                      decoration:
                          BoxDecoration(

                        color: Colors.white24,

                        borderRadius:
                            BorderRadius
                                .circular(20),
                      ),

                      child: const Text(

                        "EVENTO DESTACADO",

                        style: TextStyle(

                          fontSize: 12,

                          fontWeight:
                              FontWeight.bold,

                          letterSpacing: 1,
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    const Text(

                      "SUSTOLIMPIADAS 2026",

                      style: TextStyle(

                        fontSize: 30,

                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 12),

                    const Text(

                      "Participa en actividades, deportes y eventos interactivos dentro del campus.",

                      style: TextStyle(

                        color: Colors.white70,

                        fontSize: 15,
                      ),
                    ),

                    const SizedBox(height: 25),

                    ElevatedButton(

                      onPressed: () {

                        onNavigate(1);
                      },

                      style:
                          ElevatedButton
                              .styleFrom(

                        backgroundColor:
                            Colors.white,

                        foregroundColor:
                            AppColors
                                .primaryGreen,

                        padding:
                            const EdgeInsets
                                .symmetric(

                          horizontal: 22,

                          vertical: 14,
                        ),

                        shape:
                            RoundedRectangleBorder(

                          borderRadius:
                              BorderRadius
                                  .circular(
                                      18),
                        ),
                      ),

                      child: const Text(

                        "Ver actividades",

                        style: TextStyle(

                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 35),


              const Text(

                "Últimas noticias",

                style: TextStyle(

                  color:
                      AppColors.softWhite,

                  fontSize: 22,

                  fontWeight:
                      FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              buildNewsCard(

                icon: Icons.school,

                title:
                    "Nuevo Acuerdo con HUAWEI",

                subtitle:
                    "La nueva innovación se aproxima.",

                titleColor:
                    Colors.greenAccent,
              ),

              buildNewsCard(

                icon:
                    Icons.sports_soccer,

                title:
                    "Torneo de Futbol Varonil",

                subtitle:
                    "Registra a tu equipo.",

                titleColor:
                    Colors.orangeAccent,
              ),

              buildNewsCard(

                icon: Icons.menu_book,

                title:
                    "Biblioteca Actualizada",

                subtitle:
                    "Ven y conoce lo nuevo.",

                titleColor:
                    Colors.cyanAccent,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildNewsCard({

    required IconData icon,

    required String title,

    required String subtitle,

    required Color titleColor,

  }) {

    return Container(

      margin:
          const EdgeInsets.only(
              bottom: 15),

      padding:
          const EdgeInsets.all(18),

      decoration: BoxDecoration(

        color: AppColors.card,

        borderRadius:
            BorderRadius.circular(20),
      ),

      child: Row(

        children: [

          Container(

            padding:
                const EdgeInsets.all(
                    12),

            decoration: BoxDecoration(

              color:
                  AppColors.primaryGreen,

              borderRadius:
                  BorderRadius.circular(
                      15),
            ),

            child: Icon(

              icon,

              color: Colors.white,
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

                  style: TextStyle(

                    fontSize: 18,

                    fontWeight:
                        FontWeight.bold,

                    color: titleColor,
                  ),
                ),

                const SizedBox(height: 5),

                Text(

                  subtitle,

                  style: const TextStyle(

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