import 'package:flutter_gemini/flutter_gemini.dart';

class GeminiService {
  late Gemini _gemini;
  bool _initialized = false;

  void initialize(String apiKey) {
    if (!_initialized) {
      Gemini.init(apiKey: apiKey);
      _gemini = Gemini.instance;
      _initialized = true;
    }
  }

  // Generate summary from agenda items
  Future<String> generateAgendaSummary(
    List<Map<String, String>> agendas,
  ) async {
    try {
      if (agendas.isEmpty) {
        return 'No agendas to summarize';
      }

      String agendaText = agendas
          .asMap()
          .entries
          .map(
            (e) => '${e.key + 1}. ${e.value['title']} - ${e.value['priority']}',
          )
          .join('\n');

      String prompt =
          '''
Please provide a concise daily summary of the following agenda items. 
Include: total items, priority distribution, key tasks, and recommendations.

Agenda Items:
$agendaText

Provide the summary in a well-formatted markdown style.
''';

      try {
        var response = await _gemini.prompt(parts: [Part.text(prompt)]);
        return response?.output ?? 'Failed to generate summary';
      } catch (e) {
        print('Gemini API error: $e');
        return 'Error generating summary: $e';
      }
    } catch (e) {
      print('Error generating summary: $e');
      return 'Error generating summary: $e';
    }
  }

  // Get priority recommendations
  Future<String> getPriorityRecommendations(
    List<Map<String, String>> agendas,
  ) async {
    try {
      if (agendas.isEmpty) {
        return 'No agendas to analyze';
      }

      String agendaText = agendas
          .map((a) => '- ${a['title']} (Priority: ${a['priority']})')
          .join('\n');

      String prompt =
          '''
Based on these agenda items, provide prioritization recommendations:

$agendaText

Briefly suggest which tasks should be done first and why.
''';

      try {
        var response = await _gemini.prompt(parts: [Part.text(prompt)]);
        return response?.output ?? 'Failed to get recommendations';
      } catch (e) {
        print('Gemini API error: $e');
        return 'Error getting recommendations: $e';
      }
    } catch (e) {
      print('Error getting recommendations: $e');
      return 'Error getting recommendations: $e';
    }
  }
}
