# Contact Manager App - Setup Guide

A comprehensive Flutter application for managing contacts with Firestore backend and Cloudinary image storage.

## Features

- ✅ **Contact List**: View all contacts on the home screen with search functionality
- ✅ **Add Contact**: Create new contacts with detailed information and image upload
- ✅ **Contact Details**: View complete contact information on a dedicated screen
- ✅ **Image Upload**: Upload contact photos directly to Cloudinary
- ✅ **Delete Contact**: Remove contacts from the database
- ✅ **Search**: Find contacts by name in real-time
- ✅ **Firestore Integration**: Cloud-based data persistence
- ✅ **Well-Commented Code**: Clean, well-organized code with comprehensive comments
- ✅ **Proper Indentation**: Consistent formatting throughout

## Project Structure

```
lib/
├── main.dart                          # App entry point and theme configuration
├── models/
│   └── contact_model.dart             # Contact data model with Firestore serialization
├── services/
│   ├── firestore_service.dart         # Firestore database operations
│   └── cloudinary_service.dart        # Image upload to Cloudinary
└── screens/
    ├── home_screen.dart               # Contact list with search
    ├── add_contact_screen.dart        # Add new contact form
    └── contact_detail_screen.dart     # Individual contact details view
```

## Prerequisites

1. **Flutter SDK**: Flutter 3.9.2 or higher
2. **Firebase Project**: Create a Firebase project at https://firebase.google.com
3. **Cloudinary Account**: Sign up at https://cloudinary.com

## Installation Steps

### 1. Update Dependencies

All required packages are already added to `pubspec.yaml`:
- `firebase_core`: Firebase initialization
- `cloud_firestore`: Firestore database
- `image_picker`: Image selection from gallery/camera
- `cloudinary`: Image upload to Cloudinary
- `intl`: Date formatting

Run the following command to get dependencies:

```bash
flutter pub get
```

### 2. Firebase Setup

#### a. Update Firebase Options
Replace the contents of `lib/firebase_options.dart` with your Firebase configuration:

1. Go to [Firebase Console](https://console.firebase.google.com)
2. Create a new project or select existing
3. In Project Settings → Download the Firebase config
4. Copy the configurations to `firebase_options.dart`

#### b. Configure Firestore Security Rules

Go to Firebase Console → Firestore Database → Rules tab and set:

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Allow read and write for all users
    // For production, replace with proper authentication rules
    match /contacts/{document=**} {
      allow read, write: if true;
    }
  }
}
```

### 3. Cloudinary Setup

The app is pre-configured with:
- **Cloud Name**: `dlsgkcczy`
- **API Key**: `955923664669476`

To use your own Cloudinary account:

1. Go to [Cloudinary Dashboard](https://cloudinary.com/console)
2. Update `cloud_name` and `apiKey` in `lib/services/cloudinary_service.dart`
3. Create an unsigned upload preset:
   - Go to Settings → Upload
   - Create new unsigned preset: `cce106_contact_app`
   - Set "Folder" to your desired folder name
   - Save the preset

### 4. Run the App

```bash
flutter run
```

For a specific device/platform:
```bash
flutter run -d windows    # Windows
flutter run -d chrome     # Web
flutter run -d ios        # iOS
flutter run -d android    # Android
```

## App Usage Guide

### Home Screen
- **View Contacts**: All contacts appear in a list sorted by creation date (newest first)
- **Search**: Tap the search icon to search contacts by name
- **Add Contact**: Tap the floating action button (+) to create a new contact
- **View Details**: Tap any contact to see detailed information

### Add Contact Screen
1. **Select Image**: Tap "Select Image" to choose a photo from device gallery
2. **Enter Details**:
   - Name (required)
   - Mobile Number (required, minimum 10 digits)
   - Email (required, must contain @)
   - Home Address (required)
   - Birthday (required, select from date picker)
3. **Submit**: Tap "Add Contact" to save
4. The app will:
   - Upload image to Cloudinary
   - Save contact to Firestore
   - Return to home screen on success

### Contact Detail Screen
- **View Info**: See complete contact information
- **Delete**: Tap the delete button to remove the contact
- **Confirmation**: Confirm deletion in the dialog that appears

## Code Architecture

### Contact Model (`models/contact_model.dart`)
```dart
Contact
├── id                 // Firestore document ID
├── name              // Contact's full name
├── mobileNumber      // Phone number
├── email             // Email address
├── homeAddress       // Home address
├── birthday          // Birthday (ISO 8601 format)
├── imageUrl          // Cloudinary image URL
├── createdAt         // Creation timestamp
└── Methods
    ├── fromFirestore()     // Create from Firestore doc
    ├── toFirestore()       // Convert to Firestore map
    └── copyWith()          // Create modified copy
```

### Services

#### FirestoreService (`services/firestore_service.dart`)
- `getContactsStream()`: Stream of all contacts
- `getContact(id)`: Get single contact by ID
- `addContact(contact)`: Add new contact
- `updateContact(id, contact)`: Update existing contact
- `deleteContact(id)`: Delete contact
- `searchContacts(query)`: Search by name

#### CloudinaryService (`services/cloudinary_service.dart`)
- `uploadImage(imagePath)`: Upload image and return URL

### Screens

#### HomeScreen (`screens/home_screen.dart`)
- Display list of contacts
- Real-time search functionality
- Navigate to add/detail screens

#### AddContactScreen (`screens/add_contact_screen.dart`)
- Image picker integration
- Form validation
- Cloudinary upload
- Firestore data submission

#### ContactDetailScreen (`screens/contact_detail_screen.dart`)
- Detailed contact view
- Image display
- Delete functionality
- Contact information cards

## Troubleshooting

### Firebase Connection Issues
- Check internet connection
- Verify Firebase credentials in `firebase_options.dart`
- Ensure Firestore security rules allow access
- Check Firebase Console for errors

### Image Upload Issues
- Verify Cloudinary cloud name and API key
- Ensure unsigned upload preset exists in Cloudinary
- Check internet connection for upload
- Verify image file is valid

### Database Not Showing Data
- Check Firestore rules are properly set
- Verify data is actually being uploaded (check Firebase Console)
- Restart the app with hot reload/restart

## Important Notes

⚠️ **Security Warning**: The current Firestore rules allow public read/write. For production:
1. Implement proper authentication (Firebase Auth)
2. Update Firestore rules to require authentication
3. Move Cloudinary API key to secure backend
4. Use proper environment variables for sensitive data

## Additional Resources

- [Flutter Documentation](https://flutter.dev/docs)
- [Firebase Documentation](https://firebase.google.com/docs)
- [Firestore Documentation](https://firebase.google.com/docs/firestore)
- [Cloudinary Documentation](https://cloudinary.com/documentation)
- [Image Picker Package](https://pub.dev/packages/image_picker)

## Code Comments

All code files include comprehensive comments explaining:
- Function purposes and parameters
- Variable definitions
- Complex logic flows
- Error handling approaches
- Integration points

## License

This project is created for educational purposes.

---

**Last Updated**: December 2024
**App Version**: 1.0.0
