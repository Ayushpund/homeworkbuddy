import 'dart:io';
import 'dart:convert';
import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class GeminiRemoteDataSource {
  late final GenerativeModel _model;
  late final GenerativeModel _visionModel;

  GeminiRemoteDataSource() {
    final apiKey = dotenv.env['GEMINI_API_KEY'] ?? '';

    if (apiKey.isEmpty) {
      throw Exception('GEMINI_API_KEY not found in .env file');
    }

    // Text model for hints and solutions (Gemini 2.0)
    _model = GenerativeModel(
      model: 'gemini-2.5-flash',
      apiKey: apiKey,
    );

    // Vision model for image analysis (Gemini 2.0)
    _visionModel = GenerativeModel(
      model: 'gemini-2.5-flash',
      apiKey: apiKey,
    );
  }

  /// Get hint for a math problem
  Future<String> getHint(String problem) async {
    final prompt = '''
You are a helpful math tutor. A student is stuck on this problem:

"$problem"

Provide ONLY a helpful hint (2-3 sentences) that guides them toward the solution WITHOUT giving away the answer. Focus on:
- What concept they should think about
- What the first step might be
- A guiding question to help them think

Do NOT solve the problem. Just give a gentle nudge in the right direction.
''';

    try {
      final response = await _model.generateContent([Content.text(prompt)]);
      return response.text ?? 'Unable to generate hint. Please try again.';
    } catch (e) {
      throw Exception('Failed to get hint: $e');
    }
  }

  /// Get full step-by-step solution
  Future<Map<String, dynamic>> getSolution(String problem) async {
    final prompt = '''
You are a patient math tutor. Solve this problem step-by-step:

"$problem"

Provide your response in this EXACT JSON format (no markdown, just pure JSON):
{
  "problem": "restate the problem clearly",
  "hint": "a brief hint (what you would tell them first)",
  "steps": [
    "Step 1: Clear explanation with the work shown",
    "Step 2: Clear explanation with the work shown",
    "Step 3: Clear explanation with the work shown"
  ],
  "finalAnswer": "the final answer",
  "explanation": "why this approach works (1-2 sentences)"
}

Make sure each step is clear and educational. Use simple language. Show all mathematical work.
''';

    try {
      final response = await _model.generateContent([Content.text(prompt)]);
      final text = response.text ?? '{}';

      // Parse JSON response
      return _parseJsonResponse(text);
    } catch (e) {
      throw Exception('Failed to get solution: $e');
    }
  }

  /// Analyze image and extract math problem
  Future<String> analyzeImage(String imagePath) async {
    try {
      final imageFile = File(imagePath);
      if (!await imageFile.exists()) {
        throw Exception('Image file not found');
      }

      final imageBytes = await imageFile.readAsBytes();

      final prompt = '''
You are analyzing an image of a math problem. 

1. Extract the EXACT text of the math problem from the image
2. If there are multiple problems, extract all of them
3. Format the problem clearly and preserve all mathematical notation

Respond with ONLY the problem text, nothing else. If you cannot read a math problem in the image, say "No math problem found in image".
''';

      final response = await _visionModel.generateContent([
        Content.multi([
          TextPart(prompt),
          DataPart('image/jpeg', imageBytes),
        ])
      ]);

      final extractedText =
          response.text ?? 'Unable to read problem from image';

      if (extractedText.toLowerCase().contains('no math problem')) {
        throw Exception('No math problem detected in the image');
      }

      return extractedText;
    } catch (e) {
      throw Exception('Failed to analyze image: $e');
    }
  }

  /// Parse JSON response from Gemini (handles both pure JSON and markdown-wrapped JSON)
  Map<String, dynamic> _parseJsonResponse(String text) {
    try {
      // Remove markdown code blocks if present
      String jsonText = text.trim();

      if (jsonText.contains('```json')) {
        jsonText = jsonText.split('```json')[1].split('```')[0].trim();
      } else if (jsonText.contains('```')) {
        jsonText = jsonText.split('```')[1].split('```')[0].trim();
      }

      // Parse JSON
      final parsed = json.decode(jsonText) as Map<String, dynamic>;

      // Validate required fields
      if (!parsed.containsKey('problem') ||
          !parsed.containsKey('hint') ||
          !parsed.containsKey('steps') ||
          !parsed.containsKey('finalAnswer')) {
        throw FormatException('Missing required fields in response');
      }

      return parsed;
    } catch (e) {
      // Fallback: create a basic response from the text
      return {
        'problem': 'Problem analysis',
        'hint': 'Try breaking this down step by step',
        'steps': [text],
        'finalAnswer': 'See steps above',
        'explanation': 'Work through each step carefully',
      };
    }
  }
}
