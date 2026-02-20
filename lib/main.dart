import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'splash/splash_view.dart';
import 'splash/splash_controller.dart';
import 'auth/auth_view.dart';
import 'auth/auth_controller.dart';
import 'home/home_view.dart';
import 'home/home_controller.dart';
import 'agenda/agenda_controller.dart';
import 'summary/summary_controller.dart';
import 'profile/profile_controller.dart';
import 'mediator/mediator.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Initialize Mediator
    Mediator().initialize();

    return GetMaterialApp(
      title: 'Schedule App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.green,
          brightness: Brightness.light,
        ),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.green,
          brightness: Brightness.dark,
        ),
      ),
      themeMode: ThemeMode.system,
      initialRoute: '/splash',
      getPages: [
        GetPage(
          name: '/splash',
          page: () => const SplashView(),
          binding: BindingsBuilder(() {
            Get.put(SplashController());
          }),
        ),
        GetPage(
          name: '/auth',
          page: () => const AuthView(),
          binding: BindingsBuilder(() {
            Get.put(AuthController());
          }),
        ),
        GetPage(
          name: '/home',
          page: () => const HomeView(),
          binding: BindingsBuilder(() {
            Get.put(HomeController());
            Get.put(AgendaController());
            Get.put(SummaryController());
            Get.put(ProfileController());
          }),
        ),
      ],
    );
  }
}
