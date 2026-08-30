import 'package:flutter/material.dart';
import 'screens/dispositivo_screen.dart';
import 'screens/sensores_screen.dart';
import 'screens/bateria_screen.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'App Adaptativa E04',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.teal, useMaterial3: true),
      home: const AdaptiveShell(),
    );
  }
}

enum _Breakpoint { compact, medium, expanded }

class AdaptiveShell extends StatefulWidget {
  const AdaptiveShell({super.key});

  @override
  State<AdaptiveShell> createState() => _AdaptiveShellState();
}

class _AdaptiveShellState extends State<AdaptiveShell> {
  int _index = 0;

  static const _destinations = [
    NavigationDestination(icon: Icon(Icons.phone_android), label: 'Dispositivo'),
    NavigationDestination(icon: Icon(Icons.sensors), label: 'Sensores'),
    NavigationDestination(icon: Icon(Icons.battery_full), label: 'Batería'),
  ];

  static const _railDestinations = [
    NavigationRailDestination(icon: Icon(Icons.phone_android), label: Text('Dispositivo')),
    NavigationRailDestination(icon: Icon(Icons.sensors), label: Text('Sensores')),
    NavigationRailDestination(icon: Icon(Icons.battery_full), label: Text('Batería')),
  ];

  static const _screens = [
    DispositivoScreen(),
    SensoresScreen(),
    BateriaScreen(),
  ];

  _Breakpoint _breakpointFor(double width) {
    if (width < 600) return _Breakpoint.compact;
    if (width < 840) return _Breakpoint.medium;
    return _Breakpoint.expanded;
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final bp = _breakpointFor(constraints.maxWidth);

        if (bp == _Breakpoint.compact) {
          return Scaffold(
            appBar: AppBar(title: const Text('App Adaptativa')),
            body: SafeArea(child: _screens[_index]),
            bottomNavigationBar: NavigationBar(
              selectedIndex: _index,
              onDestinationSelected: (i) => setState(() => _index = i),
              destinations: _destinations,
            ),
          );
        }

        return Scaffold(
          appBar: AppBar(title: const Text('App Adaptativa')),
          body: SafeArea(
            child: Row(
              children: [
                NavigationRail(
                  extended: bp == _Breakpoint.expanded,
                  selectedIndex: _index,
                  onDestinationSelected: (i) => setState(() => _index = i),
                  destinations: _railDestinations,
                ),
                const VerticalDivider(width: 1),
                Expanded(child: _screens[_index]),
              ],
            ),
          ),
        );
      },
    );
  }
}