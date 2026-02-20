import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'home_controller.dart';
import '../agenda/agenda_view.dart';
import '../summary/summary_view.dart';
import '../profile/profile_view.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(
        () => IndexedStack(
          index: controller.currentIndex.value,
          children: const [AgendaView(), SummaryView(), ProfileView()],
        ),
      ),
      bottomNavigationBar: Obx(
        () => Container(
          decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.1),
                blurRadius: 20,
                offset: const Offset(0, -5),
              ),
            ],
          ),
          child: BottomNavigationBar(
            currentIndex: controller.currentIndex.value,
            onTap: controller.changeTab,
            elevation: 0,
            backgroundColor: Theme.of(context).scaffoldBackgroundColor,
            selectedItemColor: Colors.green,
            unselectedItemColor: Colors.grey[400],
            type: BottomNavigationBarType.fixed,
            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.assignment),
                label: 'Agenda',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.summarize),
                label: 'Summary',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.person),
                label: 'Profile',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
