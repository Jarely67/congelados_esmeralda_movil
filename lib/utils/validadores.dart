/// Validaciones de formularios. Cada una devuelve el mensaje de error,
/// o `null` cuando el valor es correcto (el formato que pide `validator`).
class Validadores {
  Validadores._();

  static final RegExp _correo = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

  static String? nombre(String? v) =>
      (v ?? '').trim().isEmpty ? 'Ingresa tu nombre' : null;

  static String? correo(String? v) {
    final c = (v ?? '').trim();
    if (c.isEmpty) return 'Ingresa tu correo';
    return _correo.hasMatch(c) ? null : 'Ingresa un correo válido';
  }

  static String? contrasenaLogin(String? v) =>
      (v ?? '').isEmpty ? 'Ingresa tu contraseña' : null;

  static String? contrasenaNueva(String? v) {
    final c = v ?? '';
    if (c.isEmpty) return 'Crea una contraseña';
    return c.length < 6 ? 'Debe tener al menos 6 caracteres' : null;
  }

  static String? Function(String?) confirmacion(String Function() original) =>
      (v) => (v ?? '').isEmpty
      ? 'Repite tu contraseña'
      : (v != original() ? 'Las contraseñas no coinciden' : null);
}
