import 'package:flutter/material.dart';

import '../services/auth_service.dart';
import '../utils/app_colors.dart';
import 'register_screen.dart';
import 'home_screen.dart';

class LoginScreen extends StatefulWidget {

  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() =>
      _LoginScreenState();
}

class _LoginScreenState
    extends State<LoginScreen> {

  final emailController =
      TextEditingController();

  final passwordController =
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

              const SizedBox(height: 40),

              Center(

  child: Container(

    padding:
        const EdgeInsets.all(20),

    decoration: BoxDecoration(

      color: Colors.white,

      borderRadius:
          BorderRadius.circular(
              30),
    ),

    child: Image.asset(

      'assets/images/logo.png',

      height: 150,
    ),
  ),
),

              const SizedBox(height: 30),

              const Text(

                "Bienvenido",

                style: TextStyle(

                  color:
                      AppColors.softWhite,

                  fontSize: 36,

                  fontWeight:
                      FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              const Text(

                "Inicia sesión con tu correo institucional",

                style: TextStyle(

                  color:
                      AppColors.subtitle,

                  fontSize: 16,
                ),
              ),

              const SizedBox(height: 40),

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
                                      .login(

                                email:
                                    emailController
                                        .text
                                        .trim(),

                                password:
                                    passwordController
                                        .text
                                        .trim(),
                              );

                              setState(() {

                                isLoading =
                                    false;
                              });

                              if (result !=
                                  null) {

                                    

                                ScaffoldMessenger.of(
                                        context)
                                    .showSnackBar(

                                  SnackBar(

                                    content:
                                        Text(
                                            result),
                                  ),
                                );
                              } else {

  Navigator.pushReplacement(

    context,

    MaterialPageRoute(

      builder: (context) =>
          const HomeScreen(),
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

                              "INICIAR SESIÓN",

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

                    Navigator.push(

                      context,

                      MaterialPageRoute(

                        builder:
                            (context) =>
                                const RegisterScreen(),
                      ),
                    );
                  },

                  child: const Text(

                    "¿No tienes cuenta? Regístrate",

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