import 'package:flutter/material.dart';
import 'package:pressure_monitor_app/provider/ble_provider.dart';
import 'package:pressure_monitor_app/provider/current_pressure_provider.dart';
import 'package:pressure_monitor_app/provider/navigation_provider.dart';
import 'package:pressure_monitor_app/provider/sensor_provider.dart';
import 'package:pressure_monitor_app/provider/slider_pressure_provider.dart';
import 'package:pressure_monitor_app/screens/main_screen.dart';
import 'package:pressure_monitor_app/service/notification_service.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Crear provider y cargar valores guardados
  final tireProvider = TireSensorProvider();
  await tireProvider.loadSensorsFromPrefs();

  await NotificationService().init();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => NavigationProvider()),
        ChangeNotifierProvider(create: (_) => SliderPressureProvider()),
        ChangeNotifierProvider.value(
            value: tireProvider), // provider ya cargado
        ChangeNotifierProvider(create: (_) => CurrentPressureProvider()),
        ChangeNotifierProvider(create: (_) => BleProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pressure sensor App',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0F172A),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF1E293B),
          elevation: 0,
        ),
        textTheme: const TextTheme(
          bodyMedium: TextStyle(color: Colors.white),
        ),
      ),
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const MainScreen(),
      },
    );
  }
}
