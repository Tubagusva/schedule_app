import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:uuid/uuid.dart';
import '../models/agenda_model.dart';
import '../services/storage_service.dart';
import '../mediator/mediator.dart';

class AgendaController extends GetxController {
  final StorageService _storage = StorageService();
  final Mediator _mediator = Mediator();

  RxList<Agenda> agendas = <Agenda>[].obs;
  RxBool isLoading = false.obs;
  RxString currentUserId = ''.obs;

  late TextEditingController titleController;
  late TextEditingController descriptionController;
  late TextEditingController dateTimeController;
  RxString selectedPriority = 'medium'.obs;

  @override
  void onInit() {
    super.onInit();
    titleController = TextEditingController();
    descriptionController = TextEditingController();
    dateTimeController = TextEditingController();
    _loadCurrentUser();
    _loadAgendas();
  }

  @override
  void onClose() {
    titleController.dispose();
    descriptionController.dispose();
    dateTimeController.dispose();
    super.onClose();
  }

  void _loadCurrentUser() async {
    String? userId = await _storage.getCurrentUserId();
    if (userId != null) {
      currentUserId.value = userId;
    }
  }

  void _loadAgendas() async {
    try {
      isLoading.value = true;
      List<Agenda> userAgendas = await _storage.getUserAgendas(
        currentUserId.value,
      );
      agendas.value = userAgendas;
      _mediator.data.removeAgendaItem('');
      for (var agenda in userAgendas) {
        _mediator.data.addAgendaItem(agenda);
      }
    } catch (e) {
      print('Error loading agendas: $e');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> saveAgenda() async {
    if (titleController.text.isEmpty) {
      Get.snackbar('Error', 'Please enter agenda title');
      return;
    }

    try {
      isLoading.value = true;

      Agenda newAgenda = Agenda(
        id: const Uuid().v4(),
        userId: currentUserId.value,
        title: titleController.text,
        description: descriptionController.text,
        dateTime: dateTimeController.text.isEmpty
            ? DateTime.now()
            : DateTime.parse(dateTimeController.text),
        priority: selectedPriority.value,
        status: 'pending',
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      await _storage.saveAgenda(newAgenda);
      _mediator.data.addAgendaItem(newAgenda);

      titleController.clear();
      descriptionController.clear();
      dateTimeController.clear();
      selectedPriority.value = 'medium';

      _loadAgendas();
      Get.back();
      Get.snackbar('Success', 'Agenda added successfully');
    } catch (e) {
      Get.snackbar('Error', 'Failed to save agenda: $e');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> updateAgenda(Agenda agenda) async {
    if (titleController.text.isEmpty) {
      Get.snackbar('Error', 'Please enter agenda title');
      return;
    }

    try {
      isLoading.value = true;

      Agenda updatedAgenda = agenda.copyWith(
        title: titleController.text,
        description: descriptionController.text,
        dateTime: dateTimeController.text.isEmpty
            ? agenda.dateTime
            : DateTime.parse(dateTimeController.text),
        priority: selectedPriority.value,
        updatedAt: DateTime.now(),
      );

      await _storage.saveAgenda(updatedAgenda);
      _mediator.data.updateAgendaItem(updatedAgenda);

      titleController.clear();
      descriptionController.clear();
      dateTimeController.clear();
      selectedPriority.value = 'medium';

      _loadAgendas();
      Get.back();
      Get.snackbar('Success', 'Agenda updated successfully');
    } catch (e) {
      Get.snackbar('Error', 'Failed to update agenda: $e');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> deleteAgenda(String agendaId) async {
    try {
      isLoading.value = true;
      await _storage.deleteAgenda(agendaId);
      _mediator.data.removeAgendaItem(agendaId);
      _loadAgendas();
      Get.snackbar('Success', 'Agenda deleted successfully');
    } catch (e) {
      Get.snackbar('Error', 'Failed to delete agenda: $e');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> toggleAgendaStatus(Agenda agenda) async {
    try {
      String newStatus = agenda.status == 'pending' ? 'completed' : 'pending';
      Agenda updatedAgenda = agenda.copyWith(
        status: newStatus,
        updatedAt: DateTime.now(),
      );

      await _storage.saveAgenda(updatedAgenda);
      _mediator.data.updateAgendaItem(updatedAgenda);
      _loadAgendas();
    } catch (e) {
      Get.snackbar('Error', 'Failed to update agenda status: $e');
    }
  }

  void editAgenda(Agenda agenda) {
    titleController.text = agenda.title;
    descriptionController.text = agenda.description;
    dateTimeController.text = agenda.dateTime.toIso8601String();
    selectedPriority.value = agenda.priority;
  }

  void clearForm() {
    titleController.clear();
    descriptionController.clear();
    dateTimeController.clear();
    selectedPriority.value = 'medium';
  }
}
