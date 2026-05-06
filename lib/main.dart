import 'package:flutter/material.dart';

void main() {
  runApp(const ProyectoFinalProgramacionIII());
}

class ProyectoFinalProgramacionIII extends StatelessWidget {
  const ProyectoFinalProgramacionIII({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gestión de Información Externa',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Aquí es donde sincronizarás los datos con la API y el C++ (Fase 2)
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Proyecto Final - Programación III'),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
      ),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.api_rounded, size: 80, color: Colors.blue),
            SizedBox(height: 20),
            Text(
              'Esperando conexión con API...',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 40, vertical: 10),
              child: Text(
                'Fase 1: Definición de Estructura y Conectividad',
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}