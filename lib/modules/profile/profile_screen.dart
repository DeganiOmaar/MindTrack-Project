// lib/modules/profile/profile_screen.dart
// ignore_for_file: depend_on_referenced_packages

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quickalert/quickalert.dart';

import '../auth/login_screen.dart';
import 'edit_profile.dart';
import 'profilecard.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  Map<String, dynamic>? userData;
  bool isLoading = true;

  Future<void> _loadUserData() async {
    setState(() => isLoading = true);
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) {
        setState(() => isLoading = false);
        return;
      }

      final doc = await FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .get();

      if (doc.exists) {
        userData = doc.data();
      }
    } catch (e) {
      QuickAlert.show(
        context: context,
        type: QuickAlertType.error,
        title: "Erreur",
        text: "Impossible de charger vos informations.",
      );
    } finally {
      if (mounted) {
        setState(() => isLoading = false);
      }
    }
  }

  Future<void> _deleteAccount() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    QuickAlert.show(
      context: context,
      type: QuickAlertType.confirm,
      title: "Confirmation",
      text: "Voulez-vous vraiment supprimer votre compte ?",
      confirmBtnText: "Oui",
      cancelBtnText: "Annuler",
      onConfirmBtnTap: () async {
        Navigator.of(context).pop(); // fermer la boîte de dialogue

        try {
          final uid = user.uid;

          // Supprimer le document Firestore
          await FirebaseFirestore.instance
              .collection('users')
              .doc(uid)
              .delete();

          // Supprimer le compte FirebaseAuth
          await user.delete();

          // Déconnexion
          await FirebaseAuth.instance.signOut();

          // Redirection vers LoginPage
          if (mounted) {
            Get.offAll(() => const LoginPage());
          }
        } catch (e) {
          QuickAlert.show(
            context: context,
            type: QuickAlertType.error,
            title: "Erreur",
            text: "Impossible de supprimer le compte.",
          );
        }
      },
    );
  }

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(
        backgroundColor: Colors.white,
        body: Center(
          child: CircularProgressIndicator(color: Colors.teal),
        ),
      );
    }

    final nom = (userData?['nom'] ?? '').toString();
    final prenom = (userData?['prenom'] ?? '').toString();
    final email = (userData?['email'] ?? '').toString();
    final age = userData?['age']?.toString() ?? '';
    final phone = (userData?['phone'] ?? '').toString();
    final role = (userData?['role'] ?? '').toString();
    final anniversaire = (userData?['anniversaire'] ?? '').toString();

    String _capitalize(String s) {
      if (s.isEmpty) return s;
      return s[0].toUpperCase() + s.substring(1);
    }

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        title: const Text(
          "Profil",
          style: TextStyle(fontWeight: FontWeight.w700, fontSize: 19),
        ),
      ),
      body: Container(
        padding: const EdgeInsets.symmetric(horizontal: 35),
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 20),
              Image.asset(
                'assets/images/avatar.png',
                height: 100,
                width: 100,
                fit: BoxFit.cover,
              ),
              const SizedBox(height: 10),
              Text(
                "${_capitalize(nom)} ${_capitalize(prenom)}",
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 17,
                ),
              ),
              Text(
                email,
                style: const TextStyle(
                  fontSize: 16,
                  color: Colors.black87,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              if (age.isNotEmpty)
                Text(
                  "Âge : $age",
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.black54,
                  ),
                ),
              if (phone.isNotEmpty)
                Text(
                  "Téléphone : $phone",
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.black54,
                  ),
                ),
              if (role.isNotEmpty)
                Text(
                  "Rôle : $role",
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.black54,
                  ),
                ),
              if (anniversaire.isNotEmpty)
                Text(
                  "Anniversaire : $anniversaire",
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.black54,
                  ),
                ),
              const SizedBox(height: 15),
              SizedBox(
                width: 200,
                child: ElevatedButton(
                  onPressed: () async {
                    final shouldRefresh = await Get.to(
                      () => const EditProfile(),
                      transition: Transition.fadeIn,
                    );
                    if (shouldRefresh == true) {
                      await _loadUserData();
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.teal,
                    side: BorderSide.none,
                    shape: const StadiumBorder(),
                  ),
                  child: const Text(
                    "Modifier Votre Profil",
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 15),
              const Divider(color: Colors.white),
              const SizedBox(height: 10),
              ProfileCard(
                text: "Changer la langue",
                icon: Icons.language,
                onPressed: () {},
              ),
              ProfileCard(
                text: "Paramètres",
                icon: Icons.settings,
                onPressed: () {},
              ),
              const SizedBox(height: 10),
              ProfileCard(
                text: "Obtenir de l'aide",
                icon: Icons.help,
                onPressed: () {},
              ),
              const SizedBox(height: 10),
              ProfileCard(
                text: "À propos de nous",
                icon: Icons.info,
                onPressed: () {},
              ),
              const SizedBox(height: 10),
              ProfileCard(
                text: "Supprimer le compte",
                icon: Icons.delete_forever,
                onPressed: _deleteAccount,
              ),
              const SizedBox(height: 10),
              ListTile(
                onTap: () async {
                  await FirebaseAuth.instance.signOut();
                  Get.offAll(() => const LoginPage());
                },
                leading: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(100),
                    color: Colors.teal.withOpacity(0.1),
                  ),
                  child: const Icon(
                    Icons.logout,
                    color: Colors.red,
                  ),
                ),
                title: const Text(
                  "Déconnecter",
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: Colors.red,
                  ),
                ),
                trailing: Container(
                  width: 30,
                  height: 30,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(100),
                    color: Colors.grey.withOpacity(0.1),
                  ),
                  child: const Icon(
                    Icons.arrow_forward_ios,
                    color: Colors.black45,
                    size: 18,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}