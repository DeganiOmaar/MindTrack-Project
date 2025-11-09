// ignore_for_file: depend_on_referenced_packages, unused_local_variable

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/register_controller.dart';
import 'login_screen.dart';
import 'registartiontextfield.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final RegisterController controller = Get.put(RegisterController());
  bool isPasswordVisible = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      resizeToAvoidBottomInset: false,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 25.0, vertical: 15.0),
        child: Form(
          key: controller.formKey,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 120),
                const Text(
                  "Inscription",
                  style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 5),
                const Text(
                  "Rejoignez notre communauté en quelques étapes simples.",
                  style: TextStyle(color: Colors.black),
                ),
                const SizedBox(height: 50),
                Row(
                  children: [
                    Expanded(
                      child: RegistrationTextField(
                        icon: CupertinoIcons.person,
                        text: "  Nom",
                        controller: controller.nomController,
                        validator: (value) =>
                            value == null || value.isEmpty
                                ? "Entrez un nom valide"
                                : null,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: RegistrationTextField(
                        icon: CupertinoIcons.person,
                        text: "Prénom",
                        controller: controller.prenomController,
                        validator: (value) =>
                            value == null || value.isEmpty
                                ? "Entrez un prénom valide"
                                : null,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 30),
                RegistrationTextField(
                  icon: CupertinoIcons.calendar,
                  text: "Âge",
                  controller: controller.ageController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Entrez votre âge";
                    }
                    final age = int.tryParse(value);
                    if (age == null || age <= 0) {
                      return "Âge invalide";
                    }
                    return null;
                  },
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: 30),
                RegistrationTextField(
                  icon: CupertinoIcons.mail,
                  text: "  Email",
                  controller: controller.emailController,
                  validator: (email) {
                    return email != null &&
                            email.contains(RegExp(
                                r"^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]+"))
                        ? null
                        : "Entrez un email valide";
                  },
                ),
                const SizedBox(height: 30),
                TextFormField(
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Entrez au moins 6 caractères";
                    } else if (value.length < 6) {
                      return "Mot de passe trop court";
                    }
                    return null;
                  },
                  obscureText: isPasswordVisible,
                  controller: controller.passwordController,
                  decoration: InputDecoration(
                    suffixIcon: GestureDetector(
                      onTap: () {
                        setState(() {
                          isPasswordVisible = !isPasswordVisible;
                        });
                      },
                      child: Icon(
                        isPasswordVisible
                            ? CupertinoIcons.eye
                            : CupertinoIcons.eye_slash,
                        color: Colors.black,
                        size: 22,
                      ),
                    ),
                    prefixIcon: const Icon(
                      CupertinoIcons.lock_rotation_open,
                      color: Colors.black,
                      size: 22,
                    ),
                    hintText: "Mot de passe",
                    hintStyle:
                        const TextStyle(color: Colors.black, fontSize: 16),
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
                    contentPadding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                ),
                const SizedBox(height: 30),
                TextFormField(
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Entrez au moins 6 caractères";
                    } else if (value.length < 6) {
                      return "Mot de passe trop court";
                    }
                    return null;
                  },
                  obscureText: isPasswordVisible,
                  controller: controller.confirmPasswordController,
                  decoration: InputDecoration(
                    suffixIcon: GestureDetector(
                      onTap: () {
                        setState(() {
                          isPasswordVisible = !isPasswordVisible;
                        });
                      },
                      child: Icon(
                        isPasswordVisible
                            ? CupertinoIcons.eye
                            : CupertinoIcons.eye_slash,
                        color: Colors.black,
                        size: 22,
                      ),
                    ),
                    prefixIcon: const Icon(
                      CupertinoIcons.lock_rotation_open,
                      color: Colors.black,
                      size: 22,
                    ),
                    hintText: "Confirmer mot de passe",
                    hintStyle:
                        const TextStyle(color: Colors.black, fontSize: 16),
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
                    contentPadding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                ),
                const SizedBox(height: 20),
                Obx(
                  () => Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: controller.isLoading.value
                              ? null
                              : () => controller.registerUser(context),
                          style: ButtonStyle(
                            backgroundColor:
                                WidgetStateProperty.all(Colors.teal),
                            padding: WidgetStateProperty.all(
                              const EdgeInsets.symmetric(vertical: 13),
                            ),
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
                                  "Enregistrer",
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
                    "Vous avez un compte?",
                    style: TextStyle(
                        color: Colors.black, fontWeight: FontWeight.w700),
                  ),
                  TextButton(
                    onPressed: () {
                      Get.off(() => const LoginPage(),
                          transition: Transition.upToDown);
                    },
                    child: const Text(
                      "Se connecter",
                      style: TextStyle(
                        color: Colors.teal,
                        fontWeight: FontWeight.bold,
                        fontSize: 17,
                      ),
                    ),
                  ),
                ]),
              ],
            ),
          ),
        ),
      ),
    );
  }
}