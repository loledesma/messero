enum ItemDestino { cocina, bar }

class MenuItem {
  final String id;
  final String nombre;
  final String descripcion;
  final double precio;
  final String categoria;
  final String? urlImagen;
  final ItemDestino destino;

  MenuItem({
    required this.id,
    required this.nombre,
    required this.descripcion,
    required this.precio,
    required this.categoria,
    this.urlImagen,
    required this.destino,
  });
  
  // Aquí irían los métodos fromJson y toJson, similares al modelo Usuario.
}