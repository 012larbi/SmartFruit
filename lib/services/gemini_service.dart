import 'dart:convert';
import 'dart:typed_data';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';

class GeminiService {
  // Clé API
  static const String _apiKey = 'AIzaSyBJu_hF8kOmnDnkaXLlq_7Qh492JYJZTPk';

  // UNIQUEMENT gemma-3-27b-it comme demandé !
  static const String _model = 'gemma-3-27b-it';

  static const String _baseUrl = 'https://generativelanguage.googleapis.com/v1beta/models';

  /// Envoyer un message texte
  Future<Map<String, dynamic>> sendMessage(String message) async {
    try {
      final url = Uri.parse('$_baseUrl/$_model:generateContent?key=$_apiKey');

      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'contents': [{'parts': [{'text': message}]}],
          'generationConfig': {
            'temperature': 0.7,
            'topK': 40,
            'topP': 0.95,
            'maxOutputTokens': 1024,
          },
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        String text = _extractText(data);
        return {'success': true, 'text': text};
      } else {
        final error = jsonDecode(response.body);
        return {'success': false, 'error': error['error']?['message'] ?? 'Erreur ${response.statusCode}'};
      }
    } catch (e) {
      return {'success': false, 'error': 'Erreur: $e'};
    }
  }

  /// Classifier un fruit avec une image - utilise gemma-3-27b-it
  Future<Map<String, dynamic>> classifyFruit(XFile imageFile) async {
    try {
      final Uint8List imageBytes = await imageFile.readAsBytes();
      final base64Image = base64Encode(imageBytes);

      // Utiliser gemma-3-27b-it avec l'image
      final url = Uri.parse('$_baseUrl/$_model:generateContent?key=$_apiKey');

      final prompt = '''
Analyse cette image et identifie le fruit présent.
Réponds UNIQUEMENT en JSON avec ce format:
{"fruit": "nom du fruit en français", "confidence": "pourcentage", "description": "courte description"}

Si ce n'est pas un fruit:
{"fruit": "Non identifié", "confidence": "0%", "description": "Pas un fruit reconnu"}
''';

      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'contents': [{
            'parts': [
              {'text': prompt},
              {'inline_data': {'mime_type': 'image/jpeg', 'data': base64Image}}
            ]
          }],
          'generationConfig': {'temperature': 0.3, 'maxOutputTokens': 512},
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        String text = _extractText(data);

        // Parser le JSON
        final jsonMatch = RegExp(r'\{[^}]+\}').firstMatch(text);
        if (jsonMatch != null) {
          try {
            final parsed = jsonDecode(jsonMatch.group(0)!);
            return {
              'success': true,
              'fruitName': parsed['fruit'] ?? 'Inconnu',
              'confidence': parsed['confidence'] ?? 'N/A',
              'description': parsed['description'] ?? '',
            };
          } catch (_) {}
        }

        return {'success': true, 'fruitName': 'Fruit', 'confidence': 'N/A', 'description': text};
      }

      final error = jsonDecode(response.body);
      return {'success': false, 'error': error['error']?['message'] ?? 'Erreur ${response.statusCode}'};
    } catch (e) {
      return {'success': false, 'error': 'Erreur: $e'};
    }
  }

  /// Obtenir des informations sur un fruit
  Future<Map<String, dynamic>> getFruitInfo(String fruitName) async {
    return sendMessage('''
Donne des informations concises sur "$fruitName" en français:
🌍 Origine:
💪 Bienfaits pour la santé:
🍽️ Comment le consommer:
📅 Saison idéale:
''');
  }

  String _extractText(Map<String, dynamic> data) {
    String text = '';
    if (data['candidates'] != null && data['candidates'].isNotEmpty) {
      final parts = data['candidates'][0]['content']?['parts'];
      if (parts != null) {
        for (var part in parts) {
          if (part['text'] != null) text += part['text'];
        }
      }
    }
    return text;
  }
}

