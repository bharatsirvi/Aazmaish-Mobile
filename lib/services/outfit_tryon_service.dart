import 'dart:typed_data';
import 'dart:io';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';

class OutfitTryOnService {
  static String get _apiBase =>
      dotenv.env['API_BASE_URL'] ?? 'http://192.168.1.15:3000';

  static String get _apiPassword => dotenv.env['API_PASSWORD'] ?? '1234567';

  Future<Map<String, dynamic>> processOutfitTryOn({
    required File personImage,
    required File outfitImage,
  }) async {
    try {
      // Debug info (minimal)
      // ignore: avoid_print
      print('DEBUG: Using API at $_apiBase');

      var request = http.MultipartRequest(
        'POST',
        Uri.parse('$_apiBase/api/outfit-tryon'),
      );

      request.headers['x-api-password'] = _apiPassword;

      request.files.add(
        await http.MultipartFile.fromPath('personImage', personImage.path),
      );
      request.files.add(
        await http.MultipartFile.fromPath('outfitImage', outfitImage.path),
      );

      var response = await request.send();
      var responseData = await response.stream.bytesToString();

      // ignore: avoid_print
      print('DEBUG: Response Status Code: ${response.statusCode}');

      if (response.statusCode == 200) {
        var jsonData = json.decode(responseData);
        // ignore: avoid_print
        print('DEBUG: Success');
        return jsonData;
      } else {
        // ignore: avoid_print
        print('DEBUG: Non-200 status code: ${response.statusCode}');
        var errorData = json.decode(responseData);
        return {
          'success': false,
          'message': errorData['message'] ?? 'API request failed',
          'error': errorData['error'] ?? 'API Error: ${response.statusCode}',
        };
      }
    } catch (e) {
      // ignore: avoid_print
      print('DEBUG: Exception: $e');

      // Provide more specific error messages
      String errorMessage;
      if (e.toString().contains('SocketException')) {
        errorMessage =
            'Cannot connect to server. Make sure:\n'
            '1. Your server is running on port 3000\n'
            '2. You are using the correct IP address\n'
            '3. Check your network connection';
      } else {
        errorMessage = 'Request failed: $e';
      }

      return {'success': false, 'message': errorMessage, 'error': e.toString()};
    }
  }

  // (removed) testConnection helper was unused

  Uint8List? decodeBase64Image(String base64String) {
    try {
      return base64Decode(base64String);
    } catch (e) {
      print('DEBUG: Failed to decode base64: $e');
      return null;
    }
  }
}
