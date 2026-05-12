class DatoModelo {
  final int idTarea;
  final int idUsuario;
  final String titulo;
  final bool Completado;

  DatoModelo({
    required this.idTarea,
    required this.idUsuario,
    required this.titulo,
    required this.Completado,
  });

  // Constructor Factory para el mapeo desde el JSON [cite: 3, 8]
  factory DatoModelo.fromJson(Map<String, dynamic> json) {
    return DatoModelo(
      idTarea: json['id'],
      idUsuario: json['userId'],
      titulo: json['title'],
      Completado: json['completed'],
    );
  }
}