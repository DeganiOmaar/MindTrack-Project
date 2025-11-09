// ignore_for_file: depend_on_referenced_packages

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quickalert/quickalert.dart';
import '../modules/home_shell.dart';

class LoginController extends GetxController {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  RxString emailError = ''.obs;
  RxString passwordError = ''.obs;
  RxBool isLoading = false.obs;

  Future<void> loginUser(BuildContext context) async {
    emailError.value = '';
    passwordError.value = '';

    final email = emailController.text.trim();
    final password = passwordController.text.trim();

    // Vérification du format de l'email
    if (!GetUtils.isEmail(email)) {
      QuickAlert.show(
        context: context,
        type: QuickAlertType.error,
        title: "Email invalide",
        text: "Veuillez entrer un email valide.",
      );
      _clearFields();
      return;
    }

    try {
      isLoading.value = true;

      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      _clearFields();
      Get.offAll(() => const HomeShell());
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found' || e.code == 'invalid-credential') {
        QuickAlert.show(
          context: context,
          type: QuickAlertType.error,
          title: "Utilisateur introuvable",
          text: "Aucun utilisateur trouvé avec ces identifiants.",
        );
      } else if (e.code == 'wrong-password') {
        passwordError.value = "Mot de passe incorrect.";
      } else if (e.code == 'invalid-email') {
        QuickAlert.show(
          context: context,
          type: QuickAlertType.error,
          title: "Email invalide",
          text: "Veuillez entrer un email valide.",
        );
      } else {
        QuickAlert.show(
          context: context,
          type: QuickAlertType.error,
          title: "Erreur",
          text: "Une erreur est survenue. Veuillez réessayer.",
        );
      }

      _clearFields();
    } finally {
      isLoading.value = false;
    }
  }

  void clearEmailError() {
    if (emailError.isNotEmpty) emailError.value = '';
  }

  void clearPasswordError() {
    if (passwordError.isNotEmpty) passwordError.value = '';
  }

  void _clearFields() {
    emailController.clear();
    passwordController.clear();
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}