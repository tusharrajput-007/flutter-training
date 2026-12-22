class User {
  User({
    this.id,
    required this.name,
    required this.age,
    required this.dob,
    required this.gender,
    required this.email,
    required this.password,
  });

  final int? id;
  final String name;
  final int age;
  final String dob;
  final String gender;
  final String email;
  final String password;

  Map<String, Object?> toMap() {
    return {
      'name': name,
      'age': age,
      'dob': dob,
      'gender': gender,
      'email': email,
      'password': password,
    };
  }

  factory User.fromMap(Map<String, Object?> map) {
    return User(
      id: map['id'] as int,
      name: map['name'] as String,
      age: map['age'] as int,
      dob: map['dob'] as String,
      gender: map['gender'] as String,
      email: map['email'] as String,
      password: map['password'] as String,
    );
  }
}
