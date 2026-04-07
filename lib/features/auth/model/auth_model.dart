class AppUser {
  final String fullName;
  final String email;
  final String password;
  final String gender;
  final String phone;

  const AppUser({
    required this.fullName,
    required this.email,
    required this.password,
    required this.gender,
    required this.phone,
  });

  AppUser copyWith({
    String? fullName,
    String? email,
    String? password,
    String? gender,
    String? phone,
  }) {
    return AppUser(
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      password: password ?? this.password,
      gender: gender ?? this.gender,
      phone: phone ?? this.phone,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'fullName': fullName,
      'email': email,
      'password': password,
      'gender': gender,
      'phone': phone,
    };
  }

  factory AppUser.fromMap(Map<String, dynamic> map) {
    return AppUser(
      fullName: map['fullName']?.toString() ?? '',
      email: map['email']?.toString() ?? '',
      password: map['password']?.toString() ?? '',
      gender: map['gender']?.toString() ?? '',
      phone: map['phone']?.toString() ?? '',
    );
  }

  @override
  String toString() {
    return 'AppUser(fullName: $fullName, email: $email, gender: $gender, phone: $phone)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is AppUser &&
        other.fullName == fullName &&
        other.email == email &&
        other.password == password &&
        other.gender == gender &&
        other.phone == phone;
  }

  @override
  int get hashCode {
    return fullName.hashCode ^
        email.hashCode ^
        password.hashCode ^
        gender.hashCode ^
        phone.hashCode;
  }
}
