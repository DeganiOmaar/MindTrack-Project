// ignore_for_file: depend_on_referenced_packages, unused_local_variable

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/login_controller.dart';
import 'register.dart';
import 'registartiontextfield.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final LoginController controller = Get.put(LoginController());
  bool isPasswordVisible = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        title: const Text(
          'MindTrack',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
      ),
      resizeToAvoidBottomInset: false,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 25.0, vertical: 15.0),
        child: Form(
          key: controller.formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 10),
                const Row(
                  children: [
                    Text(
                      "Connecter",
                      style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                const SizedBox(height: 15),
                const Row(
                  children: [
                    Expanded(
                      child: Text(
                        "Accédez à votre espace personnel en toute sécurité.",
                        style: TextStyle(color: Colors.black),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 30),

                /// EMAIL FIELD
                Obx(
                  () => Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      RegistrationTextField(
                        icon: CupertinoIcons.mail,
                        text: "  Email",
                        controller: controller.emailController,
                        validator: (email) {
                          if (email == null || email.isEmpty) {
                            return "Veuillez entrer un email.";
                          }
                          return null;
                        },
                      ),
                      if (controller.emailError.value.isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.only(top: 5, left: 10),
                          child: Text(
                            controller.emailError.value,
                            style: const TextStyle(
                              color: Colors.red,
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                /// PASSWORD FIELD
                Obx(
                  () => Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TextFormField(
                        controller: controller.passwordController,
                        obscureText: isPasswordVisible,
                        onChanged: (_) => controller.clearPasswordError(),
                        validator: (value) {
                          return value!.isEmpty ? "Vérifier le mot de passe" : null;
                        },
                        decoration: InputDecoration(
                          suffixIcon: GestureDetector(
                            onTap: () {
                              setState(() {
                                isPasswordVisible = !isPasswordVisible;
                              });
                            },
                            child: isPasswordVisible
                                ? const Icon(
                                    CupertinoIcons.eye,
                                    color: Colors.black,
                                    size: 22,
                                  )
                                : const Icon(
                                    CupertinoIcons.eye_slash,
                                    color: Colors.black,
                                    size: 22,
                                  ),
                          ),
                          prefixIcon: const Padding(
                            padding: EdgeInsets.only(top: 2.0, left: 3.0),
                            child: Icon(
                              CupertinoIcons.lock_rotation_open,
                              color: Colors.black,
                              size: 22,
                            ),
                          ),
                          hintText: "Mot de passe",
                          hintStyle: const TextStyle(color: Colors.black, fontSize: 16),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(25),
                            borderSide: const BorderSide(color: Colors.black),
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(25),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(25),
                            borderSide: const BorderSide(color: Colors.black),
                          ),
                          contentPadding:
                              const EdgeInsets.symmetric(vertical: 12),
                        ),
                      ),
                      if (controller.passwordError.value.isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.only(top: 5, left: 10),
                          child: Text(
                            controller.passwordError.value,
                            style: const TextStyle(
                              color: Colors.red,
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),

                const SizedBox(height: 35),

                /// BUTTON
                Obx(
                  () => Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: controller.isLoading.value
                              ? null
                              : () {
                                  controller.clearEmailError();
                                  controller.clearPasswordError();
                                  controller.loginUser(context);
                                },
                          style: ButtonStyle(
                            backgroundColor:
                                WidgetStateProperty.all(Colors.teal),
                            padding: WidgetStateProperty.all(
                                const EdgeInsets.symmetric(vertical: 13)),
                            shape: WidgetStateProperty.all(
                              RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(25),
                              ),
                            ),
                          ),
                          child: controller.isLoading.value
                              ? const SizedBox(
                                  height: 22,
                                  width: 22,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: Colors.white,
                                  ),
                                )
                              : const Text(
                                  "Connecter",
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                  const Text(
                    "Vous n'avez pas de compte?",
                    style: TextStyle(
                        color: Colors.black, fontWeight: FontWeight.w500),
                  ),
                  TextButton(
                    onPressed: () {
                      Get.off(() => const RegisterPage(),
                          transition: Transition.downToUp);
                    },
                    child: const Text(
                      "S'enregistrer",
                      style: TextStyle(
                        color: Colors.teal,
                        fontWeight: FontWeight.bold,
                        fontSize: 17,
                      ),
                    ),
                  )
                ]),
              ],
            ),
          ),
        ),
      ),
    );
  }
}