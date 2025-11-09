// ignore_for_file: depend_on_referenced_packages

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quickalert/quickalert.dart';
import '../models/user_model.dart';
import '../modules/home_shell.dart';

class RegisterController extends GetxController {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  final TextEditingController nomController = TextEditingController();
  final TextEditingController prenomController = TextEditingController();
  final TextEditingController ageController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  RxBool isLoading = false.obs;

  Future<void> registerUser(BuildContext context) async {
    if (!formKey.currentState!.validate()) {
      QuickAlert.show(
        context: context,
        type: QuickAlertType.error,
        title: "Erreur",
        text: "Veuillez remplir tous les champs correctement.",
      );
      return;
    }

    if (passwordController.text.trim() !=
        confirmPasswordController.text.trim()) {
      QuickAlert.show(
        context: context,
        type: QuickAlertType.error,
        title: "Erreur",
        text: "Les mots de passe ne correspondent pas.",
      );
      return;
    }

    final int? age = int.tryParse(ageController.text.trim());
    if (age == null || age <= 0) {
      QuickAlert.show(
        context: context,
        type: QuickAlertType.error,
        title: "Âge invalide",
        text: "Veuillez entrer un âge valide.",
      );
      return;
    }

    try {
      isLoading.value = true;

      final credential =
          await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );

      final String uid = credential.user!.uid;

      final user = UserModel(
        uuid: uid,
        nom: nomController.text.trim(),
        prenom: prenomController.text.trim(),
        age: age,
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );

      await FirebaseFirestore.instance
          .collection('users')
          .doc(uid)
          .set(user.toMap());

      Get.offAll(() => const HomeShell()); // ✅ redirection directe
    } on FirebaseAuthException catch (e) {
      String message = 'Une erreur est survenue.';

      if (e.code == 'weak-password') {
        message = 'Le mot de passe est trop faible.';
      } else if (e.code == 'email-already-in-use') {
        message = 'Un compte existe déjà avec cet email.';
      } else if (e.code == 'invalid-email') {
        message = 'Adresse email invalide.';
      }

      QuickAlert.show(
        context: context,
        type: QuickAlertType.error,
        title: "Erreur",
        text: message,
      );
    } catch (e) {
      QuickAlert.show(
        context: context,
        type: QuickAlertType.error,
        title: "Erreur",
        text: "Une erreur inattendue est survenue.",
      );
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    nomController.dispose();
    prenomController.dispose();
    ageController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }
}