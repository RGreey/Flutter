import 'package:flutter/material.dart';

void main() => runApp(const ThemedApp());

class ThemedApp extends StatelessWidget {
  const ThemedApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      // 1) Color base del tema (Material 3)
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF0A84FF), // cambia este valor si quieres otro esquema
        // 2) Colores de AppBar y Scaffold desde el tema
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF101C3D),
          foregroundColor: Colors.white,
          centerTitle: true,
          titleTextStyle: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w700,
            fontSize: 20,
          ),
        ),
        scaffoldBackgroundColor: const Color(0xFFF3F4F6),
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  // 3) Opacidad para los ítems del Grid (ajústala si quieres más/menos contraste)
  static const double itemOpacity = 0.85;

  static const List<IconData> icons = [
    Icons.home_rounded,
    Icons.info_rounded,
    Icons.settings_rounded,
    Icons.camera_alt_rounded,
    Icons.message_rounded,
    Icons.alarm_rounded,
    Icons.map_rounded,
    Icons.music_note_rounded,
  ];

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Personalización visual'),
        leading: IconButton(
          icon: const Icon(Icons.menu_rounded),
          onPressed: () {},
          tooltip: 'Menú',
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_active_rounded),
            tooltip: 'SnackBar',
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: const Text('Tema aplicado con colorSchemeSeed'),
                  backgroundColor: const Color(0xFF101C3D),
                  duration: const Duration(seconds: 2),
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        // 4) GridView con íconos (no texto) y fondo con opacidad para contraste
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          children: [
            for (final icon in icons)
              _GridItem(
                background: scheme.primary.withOpacity(itemOpacity),
                iconColor: Colors.white,
                icon: icon,
              ),
          ],
        ),
      ),
    );
  }
}

class _GridItem extends StatelessWidget {
  const _GridItem({
    required this.background,
    required this.iconColor,
    required this.icon,
  });

  final Color background;
  final Color iconColor;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      clipBehavior: Clip.antiAlias,
      child: Ink(
        decoration: BoxDecoration(color: background),
        child: InkWell(
          onTap: () {},
          child: Center(
            child: Icon(icon, size: 48, color: iconColor),
          ),
        ),
      ),
    );
  }
}