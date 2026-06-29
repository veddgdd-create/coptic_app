import 'package:dio/dio.dart';

class GeminiService {
  final Dio _dio = Dio();

  // Best practice: The client should invoke the server-side API proxy
  // to avoid storing secret keys locally inside the compiled application binary.
  final String _backendUrl =
      'https://coptic-church-companion.onrender.com/api/assistant';

  Future<String> askSpiritualQuestion(
      String prompt, List<Map<String, String>> history) async {
    try {
      final response = await _dio.post(
        _backendUrl,
        data: {
          'prompt': prompt,
          'history': history,
        },
        options: Options(
          headers: {
            'Content-Type': 'application/json',
          },
        ),
      );

      if (response.statusCode == 200 && response.data != null) {
        return response.data['text'] ??
            'Forgive me, beloved, but I received empty data.';
      }
      return 'Failed to reach spiritual guidance server.';
    } on DioException {
      // In a real environment, read local Mock fallback if offline, ensuring high availability
      return _offlineSpiritualReflection(prompt);
    } catch (e) {
      return 'An unexpected error occurred: $e';
    }
  }

  String _offlineSpiritualReflection(String prompt) {
    final lower = prompt.toLowerCase();
    if (lower.contains('creed')) {
      return "### The Coptic Creed (Offline View)\n\n"
          "We believe in one God, God the Father the Pantocrator, Creator of heaven and earth...\n\n"
          "*Note: You are currently offline. Please connect to the internet to chat dynamically with the Gemini Assistant.*";
    }
    return "### Spiritual Companion Reflection\n\n"
        "Thank you for your question: \"$prompt\".\n\n"
        "Your companion is currently offline, but remember: 'The Lord is my shepherd; I shall not want' (Psalm 23:1). "
        "Keep praying, and re-establish a network connection to talk to the AI Assistant.";
  }
}
