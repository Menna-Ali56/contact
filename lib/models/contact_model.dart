import 'package:image_picker/image_picker.dart';

class ContactModel {
  int? id;
  String name;
  String phone;
  String email;
  XFile image;

  ContactModel({
    this.id,
    required this.name,
    required this.phone,
    required this.email,
    required this.image,
  });

  static List<ContactModel> contacts=[];
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'phone': phone,
      'email': email,
      'image': image,
    };
  }


}