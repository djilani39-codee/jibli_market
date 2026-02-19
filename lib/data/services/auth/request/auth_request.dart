class LoginRequest {
  final String? email;
  final String? password;
  final String? id;
  final String? name;
  final String? phone;

  LoginRequest({
    this.password,
    this.email,
    this.id,
    this.name,
    this.phone,
  });

  toJson() {
    return {
      "email": email,
      "password": password,
    };
  }

//   Map<String, dynamic> jsonMap = {
//         'email': "$id@foodwood.site",
//         'password': "123456789",
//         if (phone != null) 'phone': phone,
//         if (name != null && name.trim().isNotEmpty) 'name': name
//       };
  toJsonApple() {
    return {
      'email': "$id@foodwood.site",
      'password': "123456789",
      if (phone != null) 'phone': phone,
      if (name?.trim().isNotEmpty ?? false) 'name': name
    };
  }
}
