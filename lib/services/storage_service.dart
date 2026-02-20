import 'dart:convert';
import 'package:lite_storage/lite_storage.dart';
import '../models/user_model.dart';
import '../models/agenda_model.dart';
import '../models/summary_model.dart';

class StorageService {
  static const String usersKey = 'users';
  static const String agendasKey = 'agendas';
  static const String summariesKey = 'summaries';
  static const String currentUserIdKey = 'currentUserId';

  // User methods
  Future<void> saveUser(User user) async {
    try {
      List<User> users = await getAllUsers();
      users.removeWhere((u) => u.id == user.id);
      users.add(user);
      LiteStorage.write(
        usersKey,
        jsonEncode(users.map((u) => u.toMap()).toList()),
      );
    } catch (e) {
      print('Error saving user: $e');
    }
  }

  Future<User?> getUserById(String id) async {
    try {
      List<User> users = await getAllUsers();
      return users.firstWhere((u) => u.id == id);
    } catch (e) {
      return null;
    }
  }

  Future<User?> getUserByEmail(String email) async {
    try {
      List<User> users = await getAllUsers();
      return users.firstWhere((u) => u.email == email);
    } catch (e) {
      return null;
    }
  }

  Future<List<User>> getAllUsers() async {
    try {
      String? data = LiteStorage.read(usersKey);
      if (data == null || data.isEmpty) return [];
      List<dynamic> jsonData = jsonDecode(data);
      return jsonData
          .map((item) => User.fromMap(item as Map<String, dynamic>))
          .toList();
    } catch (e) {
      print('Error getting users: $e');
      return [];
    }
  }

  // Agenda methods
  Future<void> saveAgenda(Agenda agenda) async {
    try {
      List<Agenda> agendas = await getAllAgendas();
      agendas.removeWhere((a) => a.id == agenda.id);
      agendas.add(agenda);
      LiteStorage.write(
        agendasKey,
        jsonEncode(agendas.map((a) => a.toMap()).toList()),
      );
    } catch (e) {
      print('Error saving agenda: $e');
    }
  }

  Future<void> saveAgendas(List<Agenda> agendas) async {
    try {
      LiteStorage.write(
        agendasKey,
        jsonEncode(agendas.map((a) => a.toMap()).toList()),
      );
    } catch (e) {
      print('Error saving agendas: $e');
    }
  }

  Future<void> deleteAgenda(String id) async {
    try {
      List<Agenda> agendas = await getAllAgendas();
      agendas.removeWhere((a) => a.id == id);
      await saveAgendas(agendas);
    } catch (e) {
      print('Error deleting agenda: $e');
    }
  }

  Future<Agenda?> getAgendaById(String id) async {
    try {
      List<Agenda> agendas = await getAllAgendas();
      return agendas.firstWhere((a) => a.id == id);
    } catch (e) {
      return null;
    }
  }

  Future<List<Agenda>> getAllAgendas() async {
    try {
      String? data = LiteStorage.read(agendasKey);
      if (data == null || data.isEmpty) return [];
      List<dynamic> jsonData = jsonDecode(data);
      return jsonData
          .map((item) => Agenda.fromMap(item as Map<String, dynamic>))
          .toList();
    } catch (e) {
      print('Error getting agendas: $e');
      return [];
    }
  }

  Future<List<Agenda>> getUserAgendas(String userId) async {
    try {
      List<Agenda> agendas = await getAllAgendas();
      return agendas.where((a) => a.userId == userId).toList();
    } catch (e) {
      return [];
    }
  }

  // Summary methods
  Future<void> saveSummary(Summary summary) async {
    try {
      List<Summary> summaries = await getAllSummaries();
      summaries.removeWhere((s) => s.id == summary.id);
      summaries.add(summary);
      LiteStorage.write(
        summariesKey,
        jsonEncode(summaries.map((s) => s.toMap()).toList()),
      );
    } catch (e) {
      print('Error saving summary: $e');
    }
  }

  Future<List<Summary>> getAllSummaries() async {
    try {
      String? data = LiteStorage.read(summariesKey);
      if (data == null || data.isEmpty) return [];
      List<dynamic> jsonData = jsonDecode(data);
      return jsonData
          .map((item) => Summary.fromMap(item as Map<String, dynamic>))
          .toList();
    } catch (e) {
      print('Error getting summaries: $e');
      return [];
    }
  }

  Future<List<Summary>> getUserSummaries(String userId) async {
    try {
      List<Summary> summaries = await getAllSummaries();
      return summaries.where((s) => s.userId == userId).toList();
    } catch (e) {
      return [];
    }
  }

  // Current user
  Future<void> setCurrentUserId(String userId) async {
    try {
      LiteStorage.write(currentUserIdKey, userId);
    } catch (e) {
      print('Error setting current user: $e');
    }
  }

  Future<String?> getCurrentUserId() async {
    try {
      return LiteStorage.read(currentUserIdKey);
    } catch (e) {
      return null;
    }
  }

  Future<void> clearCurrentUser() async {
    try {
      LiteStorage.write(currentUserIdKey, '');
    } catch (e) {
      print('Error clearing current user: $e');
    }
  }
}
