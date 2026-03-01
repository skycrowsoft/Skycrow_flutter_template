import 'dart:io';

class RegisterReq {
  final String name;
  final String email;
  final String phone;
  final String password;
  final String type;
  final File? imageRegistration;

  RegisterReq({
    required this.name,
    required this.email,
    required this.phone,
    required this.password,
    required this.type,
    this.imageRegistration,
  });

  Map<String, dynamic> toJson() {
    return {
      "name": name,
      "email": email,
      "phone": phone,
      "password": password,
      "type": type,
      //'image_registration': imageRegistration,
    };
  }
}
