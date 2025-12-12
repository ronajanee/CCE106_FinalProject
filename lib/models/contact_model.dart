import 'package:cloud_firestore/cloud_firestore.dart';

/// Model class for Contact data structure
class Contact {
  /// Unique identifier for the contact (Firestore document ID)
  final String id;

  /// Contact's full name
  final String name;

  /// Contact's mobile phone number
  final String mobileNumber;

  /// Contact's email address
  final String email;

  /// Contact's home address
  final String homeAddress;

  /// Contact's birthday (stored as ISO 8601 string)
  final String birthday;

  /// URL of the contact's image (stored on Cloudinary)
  final String imageUrl;

  /// Timestamp when the contact was created
  final DateTime createdAt;

  /// Constructor for Contact model
  Contact({
    required this.id,
    required this.name,
    required this.mobileNumber,
    required this.email,
    required this.homeAddress,
    required this.birthday,
    required this.imageUrl,
    required this.createdAt,
  });

  /// Factory method to create a Contact from Firestore document snapshot
  factory Contact.fromFirestore(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data()!;
    return Contact(
      id: doc.id,
      name: data['name'] ?? '',
      mobileNumber: data['mobileNumber'] ?? '',
      email: data['email'] ?? '',
      homeAddress: data['homeAddress'] ?? '',
      birthday: data['birthday'] ?? '',
      imageUrl: data['imageUrl'] ?? '',
      createdAt: (data['createdAt'] as Timestamp).toDate(),
    );
  }

  /// Convert Contact object to a map for Firestore storage
  Map<String, dynamic> toFirestore() {
    return {
      'name': name,
      'mobileNumber': mobileNumber,
      'email': email,
      'homeAddress': homeAddress,
      'birthday': birthday,
      'imageUrl': imageUrl,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }

  /// Create a copy of Contact with modified fields
  Contact copyWith({
    String? id,
    String? name,
    String? mobileNumber,
    String? email,
    String? homeAddress,
    String? birthday,
    String? imageUrl,
    DateTime? createdAt,
  }) {
    return Contact(
      id: id ?? this.id,
      name: name ?? this.name,
      mobileNumber: mobileNumber ?? this.mobileNumber,
      email: email ?? this.email,
      homeAddress: homeAddress ?? this.homeAddress,
      birthday: birthday ?? this.birthday,
      imageUrl: imageUrl ?? this.imageUrl,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
