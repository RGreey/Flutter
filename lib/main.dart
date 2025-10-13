import 'package:flutter/material.dart';

void main() => runApp(const AppBarApp());

class AppBarApp extends StatelessWidget {
  const AppBarApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: AppBarExample(),
    );
  }
}

class AppBarExample extends StatelessWidget {
  const AppBarExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // Cambios mínimos solicitados:
        backgroundColor: const Color(0xFF101C3D), // Color de fondo
        foregroundColor: Colors.white,            // Color de texto/íconos
        centerTitle: true,                        // Centrar título
        title: const Text(
          'AppBar Demo',
          // Fuente/estilo diferente
          style: TextStyle(fontWeight: FontWeight.w700, letterSpacing: 0.5),
        ),
        // Ícono/menú en el leading
        leading: IconButton(
          icon: const Icon(Icons.menu),
          tooltip: 'Menú',
          onPressed: () {},
        ),
        actions: <Widget>[
          IconButton(
            icon: const Icon(Icons.add_alert),
            tooltip: 'Show Snackbar',
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: const Text('SnackBar personalizado'),
                  backgroundColor: const Color(0xFF101C3D),
                  duration: const Duration(seconds: 2),
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.navigate_next),
            tooltip: 'Go to the next page',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (BuildContext context) {
                    return Scaffold(
                      appBar: AppBar(
                        title: const Text('Next page'),
                        centerTitle: true,
                      ),
                      body: const Center(
                        child: Text('This is the next page', style: TextStyle(fontSize: 24)),
                      ),
                    );
                  },
                ),
              );
            },
          ),
        ],
      ),
      body: const Center(child: Text('This is the home page', style: TextStyle(fontSize: 24))),
    );
  }
}