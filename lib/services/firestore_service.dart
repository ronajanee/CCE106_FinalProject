import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/contact_model.dart';

/// Service class to handle all Firestore database operations
class FirestoreService {
  /// Get singleton instance of FirebaseFirestore
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  /// Firestore collection name for contacts
  static const String contactsCollection = 'contacts';

  /// Get a stream of all contacts sorted by creation date
  /// Returns a Stream of List<Contact> ordered by createdAt in descending order
  Stream<List<Contact>> getContactsStream() {
    return _db
        .collection(contactsCollection)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) {
          return snapshot.docs
              .map((doc) => Contact.fromFirestore(doc))
              .toList();
        });
  }

  /// Get a single contact by its ID
  /// [contactId] - The unique identifier of the contact
  /// Returns a Future that resolves to a Contact object or null if not found
  Future<Contact?> getContact(String contactId) async {
    try {
      final doc = await _db
          .collection(contactsCollection)
          .doc(contactId)
          .get();

      if (doc.exists) {
        return Contact.fromFirestore(doc);
      }
      return null;
    } catch (e) {
      print('Error getting contact: $e');
      return null;
    }
  }

  /// Add a new contact to Firestore
  /// [contact] - The Contact object to add (without an ID as it will be auto-generated)
  /// Returns a Future that resolves to the document ID of the newly created contact
  Future<String> addContact(Contact contact) async {
    try {
      final docRef = await _db
          .collection(contactsCollection)
          .add(contact.toFirestore());
      return docRef.id;
    } catch (e) {
      print('Error adding contact: $e');
      rethrow;
    }
  }

  /// Update an existing contact
  /// [contactId] - The unique identifier of the contact to update
  /// [contact] - The updated Contact object
  /// Returns a Future that completes when the update is done
  Future<void> updateContact(String contactId, Contact contact) async {
    try {
      await _db
          .collection(contactsCollection)
          .doc(contactId)
          .update(contact.toFirestore());
    } catch (e) {
      print('Error updating contact: $e');
      rethrow;
    }
  }

  /// Delete a contact from Firestore
  /// [contactId] - The unique identifier of the contact to delete
  /// Returns a Future that completes when the deletion is done
  Future<void> deleteContact(String contactId) async {
    try {
      await _db.collection(contactsCollection).doc(contactId).delete();
    } catch (e) {
      print('Error deleting contact: $e');
      rethrow;
    }
  }

  /// Search contacts by name (case-insensitive partial match)
  /// [query] - The search query string
  /// Returns a list of contacts matching the query
  Stream<List<Contact>> searchContacts(String query) {
    if (query.isEmpty) {
      return getContactsStream();
    }

    // Get all contacts and filter on client side
    return getContactsStream().map((contacts) {
      return contacts
          .where((contact) =>
              contact.name.toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }
}
