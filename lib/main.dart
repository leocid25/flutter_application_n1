import 'package:flutter/material.dart';
import 'auth_service.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Biometric Auth',
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final AuthService _authService = AuthService();

  Future<void> _authenticate() async {
    bool isAuthenticated = await _authService.authenticateWithBiometrics();
    
    // Verifica se o widget ainda está montado
    if (!mounted) return;
    
    if (isAuthenticated) {
      Navigator.push(
        context, // Agora podemos usar context após verificar mounted
        MaterialPageRoute(builder: (context) => const NextScreen()),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Authentication failed')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Biometric Authentication')),
      body: Center(
        child: ElevatedButton(
          onPressed: _authenticate, // Chama o método separado
          child: const Text('Authenticate'),
        ),
      ),
    );
  }
}

class NextScreen extends StatelessWidget {
  const NextScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Authenticated')),
      body: const Center(
        child: Text('You are authenticated!'),
      ),
    );
  }
}