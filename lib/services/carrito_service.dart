import 'package:flutter/foundation.dart';
import 'package:congelados_esmeralda_movil/models/item_carrito.dart';
import 'package:congelados_esmeralda_movil/models/producto.dart';

/// Carrito compartido por toda la app (se guarda en memoria).
/// Las pantallas lo escuchan con ListenableBuilder para redibujarse solas.
class CarritoService extends ChangeNotifier {
  CarritoService._();
  static final CarritoService instancia = CarritoService._();

  /// Máximo de unidades de un mismo producto por pedido.
  static const int maxPorProducto = 10;

  final List<ItemCarrito> _items = [];

  List<ItemCarrito> get items => List.unmodifiable(_items);

  bool get estaVacio => _items.isEmpty;

  int get totalArticulos =>
      _items.fold(0, (suma, item) => suma + item.cantidad);

  double get subtotal =>
      _items.fold(0.0, (suma, item) => suma + item.subtotal);

  /// Por ahora el envío es gratis.
  double get costoEnvio => 0;

  double get total => subtotal + costoEnvio;

  ItemCarrito? _buscar(int id) {
    for (final item in _items) {
      if (item.producto.id == id) return item;
    }
    return null;
  }

  /// Unidades de un producto que hay ahora en el carrito.
  int cantidadDe(int id) => _buscar(id)?.cantidad ?? 0;

  /// Tope de unidades de un producto: el stock o el máximo por pedido.
  static int _limite(Producto producto) =>
      producto.stock < maxPorProducto ? producto.stock : maxPorProducto;

  /// Agrega unidades sin pasar del stock. Si el producto ya estaba, suma a
  /// lo que había. Devuelve cuántas unidades se agregaron de verdad.
  int agregar(Producto producto, int cantidad) {
    final existente = _buscar(producto.id);
    final actual = existente?.cantidad ?? 0;
    final nueva = (actual + cantidad).clamp(0, _limite(producto)).toInt();
    final agregadas = nueva - actual;
    if (agregadas <= 0) return 0;

    if (existente != null) {
      existente.cantidad = nueva;
    } else {
      _items.add(ItemCarrito(producto: producto, cantidad: nueva));
    }
    notifyListeners();
    return agregadas;
  }

  /// Cambia la cantidad. Con 0 o menos se quita el producto.
  void cambiarCantidad(Producto producto, int cantidad) {
    final item = _buscar(producto.id);
    if (item == null) return;
    if (cantidad <= 0) {
      _items.remove(item);
    } else {
      item.cantidad = cantidad.clamp(1, _limite(item.producto)).toInt();
    }
    notifyListeners();
  }

  /// Pone al día los productos del carrito con los datos recién bajados de la
  /// API (precio, stock, foto). Quita los que ya no existen o se agotaron y
  /// baja la cantidad de los que quedaron con menos stock.
  void actualizarProductos(List<Producto> productos) {
    final porId = {for (final p in productos) p.id: p};
    _items.removeWhere((item) {
      final nuevo = porId[item.producto.id];
      return nuevo == null || nuevo.stock <= 0;
    });
    for (var i = 0; i < _items.length; i++) {
      final item = _items[i];
      final nuevo = porId[item.producto.id]!;
      _items[i] = ItemCarrito(
        producto: nuevo,
        cantidad: item.cantidad.clamp(1, _limite(nuevo)).toInt(),
      );
    }
    notifyListeners();
  }

  void quitar(Producto producto) {
    _items.removeWhere((item) => item.producto.id == producto.id);
    notifyListeners();
  }

  void vaciar() {
    _items.clear();
    notifyListeners();
  }
}
