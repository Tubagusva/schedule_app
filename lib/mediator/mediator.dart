import 'package:get/get.dart';
import 'i_mediator.dart';
import 'i_mediator_data.dart';
import 'mediator_data.dart';

class Mediator implements IMediator {
  static final Mediator _instance = Mediator._internal();

  factory Mediator() {
    return _instance;
  }

  Mediator._internal();

  late MediatorData _data;

  void initialize() {
    _data = MediatorData();
  }

  @override
  IMediatorData get data => _data;

  @override
  Future<void> navigateTo(String routeName, {Object? arguments}) async {
    return await Get.toNamed(routeName, arguments: arguments);
  }
}
