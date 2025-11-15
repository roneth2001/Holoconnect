import 'package:cloud_firestore/cloud_firestore.dart';

class AuthModel {
  final String uid;
  final String name;
  final String phone;
  final String address;
  final String email;
  final String facebook;
  final String instagram;
  final String twitter;
  final String linkedin;
  final String github;
  final bool hasProfessionalAccount;
  final Timestamp? createdAt;

  AuthModel({
    required this.uid,
    required this.name,
    required this.phone,
    required this.address,
    required this.email,
    this.facebook = '',
    this.instagram = '',
    this.twitter = '',
    this.linkedin = '',
    this.github = '',
    this.hasProfessionalAccount = false,
    this.createdAt,
  });

  // Convert Firestore document to AuthModel
  factory AuthModel.fromDocument(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data()!;
    return AuthModel(
      uid: data['uid'] ?? '',
      name: data['name'] ?? '',
      phone: data['phone'] ?? '',
      address: data['address'] ?? '',
      email: data['email'] ?? '',
      facebook: data['facebook'] ?? '',
      instagram: data['instagram'] ?? '',
      twitter: data['twitter'] ?? '',
      linkedin: data['linkedin'] ?? '',
      github: data['github'] ?? '',
      hasProfessionalAccount: data['hasProfessionalAccount'] ?? false,
      createdAt: data['createdAt'],
    );
  }

  // Convert AuthModel to Map for Firestore
  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'name': name,
      'phone': phone,
      'address': address,
      'email': email,
      'facebook': facebook,
      'instagram': instagram,
      'twitter': twitter,
      'linkedin': linkedin,
      'github': github,
      'hasProfessionalAccount': hasProfessionalAccount,
      'createdAt': createdAt ?? FieldValue.serverTimestamp(),
    };
  }
}
