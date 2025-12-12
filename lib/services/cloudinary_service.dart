import 'dart:io';
import 'dart:typed_data';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/foundation.dart';

/// Service class to handle image upload to Cloudinary cloud storage
class CloudinaryService {
  /// Cloudinary API credentials
  static const String cloudName = 'dlsgkcczy';
  static const String uploadPreset = 'cce106_finalproject';

  /// Upload an image file to Cloudinary
  /// Supports both mobile (File) and web (bytes) platforms
  /// [imagePath] - The file path of the image to upload (mobile)
  /// [imageBytes] - The image bytes (web)
  /// Returns a Future that resolves to the secure URL of the uploaded image
  static Future<String> uploadImage(String imagePath, {Uint8List? imageBytes}) async {
    try {
      final uri = Uri.parse('https://api.cloudinary.com/v1_1/$cloudName/image/upload');
      final request = http.MultipartRequest('POST', uri);

      // Add file or bytes based on platform
      if (kIsWeb && imageBytes != null) {
        // For web: use bytes
        request.files.add(
          http.MultipartFile.fromBytes(
            'file',
            imageBytes,
            filename: 'contact_image.jpg',
          ),
        );
      } else {
        // For mobile: use file path
        final file = File(imagePath);
        request.files.add(
          await http.MultipartFile.fromPath(
            'file',
            file.path,
          ),
        );
      }

      // Add upload preset
      request.fields['upload_preset'] = uploadPreset;

      // Send the request
      final response = await request.send();

      if (response.statusCode == 200) {
        // Parse response
        final responseData = await response.stream.toBytes();
        final responseString = String.fromCharCodes(responseData);
        
        try {
          // Parse JSON response
          final jsonResponse = jsonDecode(responseString);
          final secureUrl = jsonResponse['secure_url'] ?? jsonResponse['url'];
          
          if (secureUrl != null && secureUrl.isNotEmpty) {
            print('✓ Image uploaded successfully: $secureUrl');
            return secureUrl;
          } else {
            throw Exception('No URL in response');
          }
        } catch (e) {
          // Fallback: try regex extraction
          final urlMatch = RegExp(r'"secure_url":"([^"]+)"').firstMatch(responseString);
          if (urlMatch != null) {
            final secureUrl = urlMatch.group(1);
            print('✓ Image uploaded successfully: $secureUrl');
            return secureUrl!;
          }
          throw Exception('Could not parse upload response');
        }
      } else {
        // Handle upload error - log full response for debugging
        final responseData = await response.stream.toBytes();
        final responseString = String.fromCharCodes(responseData);
        print('Upload error response: $responseString');
        throw Exception('Upload failed: ${response.statusCode} - $responseString');
      }
    } catch (e) {
      // Handle any exceptions during upload
      print('Error uploading image: $e');
      rethrow;
    }
  }
}
