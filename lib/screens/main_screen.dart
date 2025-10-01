import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:pressure_monitor_app/provider/navigation_provider.dart';
import 'package:pressure_monitor_app/components/custom_bottom_nav.dart';

import 'car_screen.dart';
import 'alarm_screen.dart';
import 'sensor_screen.dart';
import 'history_screen.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final navigationProvider = Provider.of<NavigationProvider>(context);

    const List<Widget> screens = [
      CarScreen(),
      AlarmScreen(),
      SensorScreen(),
      HistoryScreen(),
    ];

    return Scaffold(
      body: IndexedStack(
        index: navigationProvider.currentIndex,
        children: screens,
      ),
      bottomNavigationBar: CustomBottomNav(
        currentIndex: navigationProvider.currentIndex,
        onTap: (index) {
          navigationProvider.setIndex(index);
        },
      ),
    );
  }
}
