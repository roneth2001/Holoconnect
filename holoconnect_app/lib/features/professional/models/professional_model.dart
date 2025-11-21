import 'package:cloud_firestore/cloud_firestore.dart';

class ProfessionalAccountModel {
  final String uid;
  final String title;
  final String name;
  final String description;
  final List<String> keywords;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  ProfessionalAccountModel({
    required this.uid,
    required this.name,
    required this.title,
    required this.description,
    required this.keywords,
    this.createdAt,
    this.updatedAt,
  });

  // ------------------------------
  // Convert Firestore map → Model
  // ------------------------------
  factory ProfessionalAccountModel.fromMap(Map<String, dynamic> map) {
    return ProfessionalAccountModel(
      uid: map['uid'] ?? '',
      title: map['title'] ?? '',
      name: map['name'] ?? '',
      description: map['description'] ?? '',
      keywords: List<String>.from(map['keywords'] ?? []),
      createdAt: map['createdAt'] != null
          ? (map['createdAt'] as Timestamp).toDate()
          : null,
      updatedAt: map['updatedAt'] != null
          ? (map['updatedAt'] as Timestamp).toDate()
          : null,
    );
  }

  // ------------------------------
  // Convert Model → Map
  // ------------------------------
  Map<String, dynamic> toMap() {
    return {
      "uid": uid,
      "title": title,
      "description": description,
      "keywords": keywords,
      "createdAt": createdAt,
      "updatedAt": updatedAt,
    };
  }

  // ------------------------------
  // Copy With (useful for updates)
  // ------------------------------
  ProfessionalAccountModel copyWith({
    String? uid,
    String? title,
    String? description,
    List<String>? keywords,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return ProfessionalAccountModel(
      uid: uid ?? this.uid,
      title: title ?? this.title,
      name: name ?? name,
      description: description ?? this.description,
      keywords: keywords ?? this.keywords,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
