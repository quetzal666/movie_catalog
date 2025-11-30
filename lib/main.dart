import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/auth_provider.dart';
import 'providers/movie_provider.dart';
import 'screens/welcome_screen.dart';
import 'screens/catalog_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()..initialize()),
        ChangeNotifierProvider(create: (_) => MovieProvider()),
      ],
      child: MaterialApp(
        title: 'Movie Catalog',
        theme: ThemeData(
          primarySwatch: Colors.deepPurple,
          useMaterial3: true,
        ),
        home: Consumer<AuthProvider>(
          builder: (context, authProvider, child) {
            // Mostrar pantalla de carga mientras se inicializa
            if (authProvider.currentUser == null && !authProvider.isLoading) {
              // Crear admin por defecto la primera vez
              WidgetsBinding.instance.addPostFrameCallback((_) {
                authProvider.createDefaultAdmin();
              });
              return const WelcomeScreen();
            } else if (authProvider.isLoggedIn) {
              return const CatalogScreen();
            } else {
              return const WelcomeScreen();
            }
          },
        ),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}