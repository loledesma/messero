enum OrderStatus { pendiente, confirmado, en_preparacion, listo, entregado, cancelado }

// Representa un ítem dentro de un pedido, con su cantidad.
class OrderItem {
  final String itemId;
  final String nombre;
  final int cantidad;
  final double precioUnitario;

  OrderItem({
    required this.itemId,
    required this.nombre,
    required this.cantidad,
    required this.precioUnitario,
  });
}

class Pedido {
  final String id;
  final String idMesa;
  final String idCamarero;
  final List<OrderItem> items;
  final OrderStatus estado;
  final DateTime fechaCreacion;
  final double total;

  Pedido({
    required this.id,
    required this.idMesa,
    required this.idCamarero,
    required this.items,
    required this.estado,
    required this.fechaCreacion,
    required this.total,
  });

  // Aquí irían los métodos fromJson y toJson.
}