import '../models/user_model.dart';
import '../models/agenda_model.dart';
import '../models/summary_model.dart';

abstract class IMediatorData {
  // User methods
  List<Agenda> get agendaItems;
  void addAgendaItem(Agenda item);
  void removeAgendaItem(String id);
  void updateAgendaItem(Agenda item);

  // Summary methods
  List<Summary> get summaryItems;
  void addSummaryItem(Summary item);
  void updateSummaryItem(Summary item);

  // User info
  User? get currentUser;
  void setCurrentUser(User? user);
}
