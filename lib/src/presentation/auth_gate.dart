// lib/src/presentation/widgets/auth_gate.dart

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:messero/src/presentation/home_screen.dart';
import 'package:messero/src/presentation/login_screen.dart'; 

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      // Escuchamos el stream de cambios de autenticación
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        // Mientras espera la conexión inicial, muestra un loader
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        // Si el snapshot tiene datos, significa que el usuario está logueado
        if (snapshot.hasData) {
          return const HomeScreen();
        }

        // Si no tiene datos, el usuario no está logueado
        return const LoginScreen();
      },
    );
  }
}