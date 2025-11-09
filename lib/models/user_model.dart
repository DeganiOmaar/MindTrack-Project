class UserModel {
  final String uuid;
  final String nom;
  final String prenom;
  final int age;
  final String email;
  final String password;

  UserModel({
    required this.uuid,
    required this.nom,
    required this.prenom,
    required this.age,
    required this.email,
    required this.password,
  });

  Map<String, dynamic> toMap() {
    return {
      'uuid': uuid,
      'nom': nom,
      'prenom': prenom,
      'age': age,
      'email': email,
      'password': password,
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      uuid: map['uuid'] ?? '',
      nom: map['nom'] ?? '',
      prenom: map['prenom'] ?? '',
      age: map['age'] is int ? map['age'] : int.tryParse('${map['age']}') ?? 0,
      email: map['email'] ?? '',
      password: map['password'] ?? '',
    );
  }
}