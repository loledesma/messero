enum UserRole { admin, camarero, cocina, bar, caja }

class Usuario {
  final String uid;
  final String nombre;
  final String email;
  final UserRole rol;

  Usuario({
    required this.uid,
    required this.nombre,
    required this.email,
    required this.rol,
  });

  // Factory para crear un Usuario desde un mapa (lo que viene de Firestore)
  factory Usuario.fromJson(Map<String, dynamic> json) {
    return Usuario(
      uid: json['uid'],
      nombre: json['nombre'],
      email: json['email'],
      rol: UserRole.values.byName(json['rol'] ?? 'camarero'),
    );
  }

  // Método para convertir un Usuario a un mapa (para enviarlo a Firestore)
  Map<String, dynamic> toJson() {
    return {
      'uid': uid,
      'nombre': nombre,
      'email': email,
      'rol': rol.name,
    };
  }
}