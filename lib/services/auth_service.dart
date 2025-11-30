import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user.dart';

class AuthService {
  static const String _usersKey = 'users';
  static const String _currentUserKey = 'currentUser';

  // Registrar nuevo usuario
  Future<bool> register(String email, String password, {bool isAdmin = false}) async {
    final prefs = await SharedPreferences.getInstance();
    final usersJson = prefs.getStringList(_usersKey) ?? [];
    
    // Verificar si el usuario ya existe
    for (final userJson in usersJson) {
      final user = User.fromMap(jsonDecode(userJson));
      if (user.email == email) {
        return false; // Usuario ya existe
      }
    }

    // Crear nuevo usuario
    final newUser = User(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      email: email,
      password: password,
      isAdmin: isAdmin,
    );

    usersJson.add(jsonEncode(newUser.toMap()));
    await prefs.setStringList(_usersKey, usersJson);
    
    return true;
  }

  // Iniciar sesión
  Future<User?> login(String email, String password) async {
    final prefs = await SharedPreferences.getInstance();
    final usersJson = prefs.getStringList(_usersKey) ?? [];
    
    for (final userJson in usersJson) {
      final user = User.fromMap(jsonDecode(userJson));
      if (user.email == email && user.password == password) {
        // Guardar usuario actual
        await prefs.setString(_currentUserKey, jsonEncode(user.toMap()));
        return user;
      }
    }
    
    return null; // Credenciales incorrectas
  }

  // Obtener usuario actual
  Future<User?> getCurrentUser() async {
    final prefs = await SharedPreferences.getInstance();
    final userJson = prefs.getString(_currentUserKey);
    
    if (userJson != null) {
      return User.fromMap(jsonDecode(userJson));
    }
    
    return null;
  }

  // Cerrar sesión
  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_currentUserKey);
  }

  // Crear usuario administrador por defecto
  Future<void> createDefaultAdmin() async {
    await register('admin@admin.com', 'admin123', isAdmin: true);
  }
}