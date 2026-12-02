import 'package:congelados_esmeralda_movil/models/producto.dart';

/// Un producto dentro del carrito con su cantidad.
class ItemCarrito {
  final Producto producto;
  int cantidad;

  ItemCarrito({required this.producto, this.cantidad = 1});

  double get precioUnitario => producto.precio;

  double get subtotal => precioUnitario * cantidad;
}
