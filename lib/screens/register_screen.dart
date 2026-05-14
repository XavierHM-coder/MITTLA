import 'package:flutter/material.dart';

import '../services/auth_service.dart';
import '../utils/app_colors.dart';
import 'login_screen.dart';

class RegisterScreen extends StatefulWidget {

  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() =>
      _RegisterScreenState();
}

class _RegisterScreenState
    extends State<RegisterScreen> {

  final emailController =
      TextEditingController();

  final passwordController =
      TextEditingController();

  final nameController =
      TextEditingController();

  final careerController =
      TextEditingController();

  final semesterController =
      TextEditingController();

  final enrollmentController =
      TextEditingController();

  final AuthService authService =
      AuthService();

  bool isLoading = false;

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor:
          AppColors.background,

      body: SafeArea(

        child: SingleChildScrollView(

          padding:
              const EdgeInsets.all(24),

          child: Column(

            crossAxisAlignment:
                CrossAxisAlignment.start,

            children: [

              const SizedBox(height: 20),

              Center(

                child: Container(

                  padding:
                      const EdgeInsets.all(
                          20),

                  decoration: BoxDecoration(

                    color:
                        AppColors.card,

                    borderRadius:
                        BorderRadius.circular(
                            28),
                  ),

                  child: const Icon(

                    Icons.person_add_alt_1_rounded,

                    size: 70,

                    color:
                        AppColors.primaryGreen,
                  ),
                ),
              ),

              const SizedBox(height: 35),

              const Text(

                "Crear Cuenta",

                style: TextStyle(

                  color:
                      AppColors.softWhite,

                  fontSize: 34,

                  fontWeight:
                      FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              const Text(

                "Únete a la comunidad MITTLA",

                style: TextStyle(

                  color:
                      AppColors.subtitle,

                  fontSize: 16,
                ),
              ),

              const SizedBox(height: 35),

              buildInput(

                controller:
                    nameController,

                hint:
                    "Nombre completo",

                icon:
                    Icons.person_outline,
              ),

              buildInput(

                controller:
                    enrollmentController,

                hint:
                    "Número de control",

                icon:
                    Icons.badge_outlined,
              ),

              buildInput(

                controller:
                    careerController,

                hint: "Carrera",

                icon:
                    Icons.school_outlined,
              ),

              buildInput(

                controller:
                    semesterController,

                hint: "Semestre",

                icon:
                    Icons.calendar_today_outlined,
              ),

              buildInput(

                controller:
                    emailController,

                hint:
                    "Correo institucional",

                icon:
                    Icons.email_outlined,
              ),

              buildInput(

                controller:
                    passwordController,

                hint: "Contraseña",

                icon:
                    Icons.lock_outline,

                isPassword: true,
              ),

              const SizedBox(height: 35),

              SizedBox(

                width: double.infinity,

                height: 58,

                child: ElevatedButton(

                  onPressed:
                      isLoading

                          ? null

                          : () async {

                              setState(() {

                                isLoading =
                                    true;
                              });

                              String? result =

                                  await authService
                                      .register(

                                email:
                                    emailController
                                        .text
                                        .trim(),

                                password:
                                    passwordController
                                        .text
                                        .trim(),

                                name:
                                    nameController
                                        .text
                                        .trim(),

                                career:
                                    careerController
                                        .text
                                        .trim(),

                                semester:
                                    semesterController
                                        .text
                                        .trim(),

                                enrollment:
                                    enrollmentController
                                        .text
                                        .trim(),
                              );

                              setState(() {

                                isLoading =
                                    false;
                              });

                              if (result ==
                                  null) {

                                ScaffoldMessenger.of(
                                        context)
                                    .showSnackBar(

                                  const SnackBar(

                                    content: Text(

                                      "Cuenta creada correctamente",
                                    ),
                                  ),
                                );

                                Navigator.pushReplacement(

                                  context,

                                  MaterialPageRoute(

                                    builder:
                                        (context) =>
                                            const LoginScreen(),
                                  ),
                                );

                              } else {

                                ScaffoldMessenger.of(
                                        context)
                                    .showSnackBar(

                                  SnackBar(

                                    content:
                                        Text(
                                            result),
                                  ),
                                );
                              }
                            },

                  style:
                      ElevatedButton.styleFrom(

                    backgroundColor:
                        AppColors.primaryGreen,

                    shape:
                        RoundedRectangleBorder(

                      borderRadius:
                          BorderRadius.circular(
                              18),
                    ),
                  ),

                  child:
                      isLoading

                          ? const CircularProgressIndicator(

                              color:
                                  Colors.black,
                            )

                          : const Text(

                              "REGISTRARSE",

                              style:
                                  TextStyle(

                                color:
                                    Colors.black,

                                fontSize: 17,

                                fontWeight:
                                    FontWeight.bold,
                              ),
                            ),
                ),
              ),

              const SizedBox(height: 25),

              Center(

                child: TextButton(

                  onPressed: () {

                    Navigator.pushReplacement(

                      context,

                      MaterialPageRoute(

                        builder:
                            (context) =>
                                const LoginScreen(),
                      ),
                    );
                  },

                  child: const Text(

                    "¿Ya tienes cuenta? Inicia sesión",

                    style: TextStyle(

                      color:
                          AppColors.primaryGreen,

                      fontWeight:
                          FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildInput({

    required TextEditingController controller,

    required String hint,

    required IconData icon,

    bool isPassword = false,

  }) {

    return Padding(

      padding:
          const EdgeInsets.only(
              bottom: 18),

      child: TextField(

        controller: controller,

        obscureText: isPassword,

        style: const TextStyle(

          color:
              AppColors.softWhite,
        ),

        decoration: InputDecoration(

          hintText: hint,

          hintStyle: const TextStyle(

            color:
                AppColors.subtitle,
          ),

          prefixIcon: Icon(

            icon,

            color:
                AppColors.primaryGreen,
          ),

          filled: true,

          fillColor:
              AppColors.card,

          border:
              OutlineInputBorder(

            borderRadius:
                BorderRadius.circular(
                    18),

            borderSide:
                BorderSide.none,
          ),
        ),
      ),
    );
  }
}