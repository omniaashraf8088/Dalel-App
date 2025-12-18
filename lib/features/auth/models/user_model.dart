import 'package:dalel_app/core/api/end_pionts.dart';

class UserModel {
  final String profilePic;
  final String id;
  final String name;
  final String email;
  final Map<String, dynamic> address;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.profilePic,
    required this.address,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['user'][ApiKey.id],
      name: json['user'][ApiKey.name],
      email: json['user'][ApiKey.email],
      profilePic: json['user'][ApiKey.profilePic],
      address: json['user'][ApiKey.address] ,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'address': address,
      'profilePic': profilePic,
    };
  }
}
