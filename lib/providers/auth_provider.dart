import 'package:flutter/foundation.dart';
import '../models/user.dart';
import '../services/auth_service.dart';

class AuthProvider with ChangeNotifier {
  final AuthService _authService = AuthService();
  User? _currentUser;
  bool _isLoading = false;

  User? get currentUser => _currentUser;
  bool get isLoading => _isLoading;
  bool get isAdmin => _currentUser?.isAdmin ?? false;
  bool get isLoggedIn => _currentUser != null;

  // Inicializar provider
  Future<void> initialize() async {
    _currentUser = await _authService.getCurrentUser();
    notifyListeners();
  }

  // Registrar usuario
  Future<bool> register(String email, String password) async {
    _isLoading = true;
    notifyListeners();

    final success = await _authService.register(email, password);
    
    _isLoading = false;
    notifyListeners();
    
    return success;
  }

  // Iniciar sesión
  Future<bool> login(String email, String password) async {
    _isLoading = true;
    notifyListeners();

    final user = await _authService.login(email, password);
    _currentUser = user;
    
    _isLoading = false;
    notifyListeners();
    
    return user != null;
  }

  // Cerrar sesión
  Future<void> logout() async {
    await _authService.logout();
    _currentUser = null;
    notifyListeners();
  }

  // Crear admin por defecto
  Future<void> createDefaultAdmin() async {
    await _authService.createDefaultAdmin();
  }
}