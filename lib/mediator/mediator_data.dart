import 'package:get/get.dart';
import '../models/user_model.dart';
import '../models/agenda_model.dart';
import '../models/summary_model.dart';
import 'i_mediator_data.dart';

class MediatorData implements IMediatorData {
  static final MediatorData _instance = MediatorData._internal();

  factory MediatorData() {
    return _instance;
  }

  MediatorData._internal();

  final RxList<Agenda> _agendaItems = <Agenda>[].obs;
  final RxList<Summary> _summaryItems = <Summary>[].obs;
  final Rx<User?> _currentUser = Rx<User?>(null);

  @override
  List<Agenda> get agendaItems => _agendaItems;

  @override
  void addAgendaItem(Agenda item) {
    _agendaItems.add(item);
  }

  @override
  void removeAgendaItem(String id) {
    _agendaItems.removeWhere((item) => item.id == id);
  }

  @override
  void updateAgendaItem(Agenda item) {
    int index = _agendaItems.indexWhere((a) => a.id == item.id);
    if (index != -1) {
      _agendaItems[index] = item;
    }
  }

  @override
  List<Summary> get summaryItems => _summaryItems;

  @override
  void addSummaryItem(Summary item) {
    _summaryItems.add(item);
  }

  @override
  void updateSummaryItem(Summary item) {
    int index = _summaryItems.indexWhere((s) => s.id == item.id);
    if (index != -1) {
      _summaryItems[index] = item;
    }
  }

  @override
  User? get currentUser => _currentUser.value;

  @override
  void setCurrentUser(User? user) {
    _currentUser.value = user;
  }
}
