import 'package:get/get.dart';
import '../models/agenda_model.dart';
import '../models/summary_model.dart';
import '../services/storage_service.dart';
import '../services/gemini_service.dart';
import 'package:uuid/uuid.dart';

class SummaryController extends GetxController {
  final StorageService _storage = StorageService();
  final GeminiService _geminiService = GeminiService();

  RxList<Summary> summaries = <Summary>[].obs;
  RxList<Agenda> todayAgendas = <Agenda>[].obs;
  RxString currentUserId = ''.obs;
  RxString summaryText = ''.obs;
  RxBool isLoading = false.obs;
  RxString recommendationText = ''.obs;

  @override
  void onInit() {
    super.onInit();
    _loadCurrentUser();
    _initializeGemini();
    _loadTodayAgendas();
    _loadSummaries();
  }

  void _loadCurrentUser() async {
    String? userId = await _storage.getCurrentUserId();
    if (userId != null) {
      currentUserId.value = userId;
    }
  }

  void _initializeGemini() {
    // Initialize with your API key - users will need to set this
    String apiKey = 'YOUR_GEMINI_API_KEY_HERE'; // User needs to set this
    _geminiService.initialize(apiKey);
  }

  void _loadTodayAgendas() async {
    try {
      List<Agenda> userAgendas = await _storage.getUserAgendas(
        currentUserId.value,
      );
      DateTime now = DateTime.now();
      DateTime today = DateTime(now.year, now.month, now.day);

      todayAgendas.value = userAgendas.where((agenda) {
        DateTime agendaDate = DateTime(
          agenda.dateTime.year,
          agenda.dateTime.month,
          agenda.dateTime.day,
        );
        return agendaDate.isAtSameMomentAs(today);
      }).toList();
    } catch (e) {
      print('Error loading today agendas: $e');
    }
  }

  void _loadSummaries() async {
    try {
      List<Summary> userSummaries = await _storage.getUserSummaries(
        currentUserId.value,
      );
      summaries.value = userSummaries;
    } catch (e) {
      print('Error loading summaries: $e');
    }
  }

  Future<void> generateSummary() async {
    try {
      isLoading.value = true;
      summaryText.value = '';

      if (todayAgendas.isEmpty) {
        summaryText.value = 'No agendas to summarize today.';
        isLoading.value = false;
        return;
      }

      // Convert agendas to map format for Gemini
      List<Map<String, String>> agendaMaps = todayAgendas
          .map(
            (a) => {
              'title': a.title,
              'priority': a.priority,
              'status': a.status,
            },
          )
          .toList();

      String summary = await _geminiService.generateAgendaSummary(agendaMaps);
      summaryText.value = summary;

      // Save summary to storage
      Summary newSummary = Summary(
        id: const Uuid().v4(),
        userId: currentUserId.value,
        title: 'Daily Summary - ${DateTime.now().toString().split(' ')[0]}',
        content: summary,
        agendaCount: todayAgendas.length,
        completedCount: todayAgendas
            .where((a) => a.status == 'completed')
            .length,
        createdAt: DateTime.now(),
      );

      await _storage.saveSummary(newSummary);
      _loadSummaries();

      Get.snackbar('Success', 'Summary generated successfully');
    } catch (e) {
      summaryText.value = 'Error generating summary: $e';
      Get.snackbar('Error', 'Failed to generate summary: $e');
      print('Error generating summary: $e');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> getRecommendations() async {
    try {
      isLoading.value = true;
      recommendationText.value = '';

      if (todayAgendas.isEmpty) {
        recommendationText.value = 'No agendas to recommend on.';
        isLoading.value = false;
        return;
      }

      // Convert agendas to map format for Gemini
      List<Map<String, String>> agendaMaps = todayAgendas
          .map(
            (a) => {
              'title': a.title,
              'priority': a.priority,
              'status': a.status,
            },
          )
          .toList();

      String recommendations = await _geminiService.getPriorityRecommendations(
        agendaMaps,
      );
      recommendationText.value = recommendations;

      Get.snackbar('Success', 'Recommendations generated');
    } catch (e) {
      recommendationText.value = 'Error getting recommendations: $e';
      Get.snackbar('Error', 'Failed to get recommendations: $e');
      print('Error getting recommendations: $e');
    } finally {
      isLoading.value = false;
    }
  }

  int getTotalAgendas() {
    return todayAgendas.length;
  }

  int getCompletedAgendas() {
    return todayAgendas.where((a) => a.status == 'completed').length;
  }

  double getCompletionPercentage() {
    if (todayAgendas.isEmpty) return 0;
    return (getCompletedAgendas() / getTotalAgendas()) * 100;
  }
}