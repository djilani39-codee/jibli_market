class LoginRequest {
  final String? email;
  final String? password;
  final String? id;
  final String? name;
  final String? phone;
  final String? token;

  LoginRequest({
    this.password,
    this.email,
    this.id,
    this.name,
    this.phone,
    this.token,
  });

  toJson() {
    return {
      "email": email,
      if (password != null) "password": password,
      if (id != null) "id": id,
      if (name != null) "name": name,
      if (phone != null) "phone": phone,
      if (token != null) "device_token": token,
    };
  }


  toJsonApple() {
    return {
      'email': "$id@foodwood.site",
      'password': "123456789",
      if (phone != null) 'phone': phone,
      if (name?.trim().isNotEmpty ?? false) 'name': name,
      if (token != null) "device_token": token,

    };
  }
}
