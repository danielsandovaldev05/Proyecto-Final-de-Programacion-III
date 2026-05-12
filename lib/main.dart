import 'package:flutter/material.dart';
import 'services/api_service.dart';
import 'models/dato_modelo.dart';

void main() {
  runApp(const ProyectoFinalProgramacionIII());
}

class ProyectoFinalProgramacionIII extends StatelessWidget {
  const ProyectoFinalProgramacionIII({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Fase 1 - Conectividad API',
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
  // Instancia del servicio que creamos
  final ApiService _apiService = ApiService();
  late Future<List<DatoModelo>> _futureTodos;

  @override
  void initState() {
    super.initState();
    // Iniciamos la descarga de datos al abrir la app
    _futureTodos = _apiService.obtenerTareas();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Fase 1: Prueba de Conectividad'),
        centerTitle: true,
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: FutureBuilder<List<DatoModelo>>(
        future: _futureTodos,
        builder: (context, snapshot) {
          // 1. Mientras carga
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          // 2. Si hay un error (ej. no hay internet)
          else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          // 3. Cuando los datos llegan con éxito
          else if (snapshot.hasData) {
            final tareas = snapshot.data!;
            return ListView.builder(
              itemCount: tareas.length,
              itemBuilder: (context, index) {
                final tarea = tareas[index];
                return ListTile(
                  leading: CircleAvatar(child: Text('${tarea.idTarea}')),
                  title: Text(tarea.titulo),
                  subtitle: Text('Usuario: ${tarea.idUsuario}'),
                  trailing: Icon(
                    tarea.Completado ? Icons.check_circle : Icons.pending,
                    color: tarea.Completado ? Colors.green : Colors.orange,
                  ),
                );
              },
            );
          }
          return const Center(child: Text('No hay datos disponibles'));
        },
      ),
      // Botón para refrescar y demostrar "Sincronización"
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            _futureTodos = _apiService.obtenerTareas();
          });
        },
        child: const Icon(Icons.refresh),
      ),
    );
  }
}