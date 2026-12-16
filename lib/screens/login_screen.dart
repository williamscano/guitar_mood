import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:guitar_mood/screens/main_screen.dart';
import 'package:guitar_mood/services/auth_service.dart';
import 'package:guitar_mood/styles/app_styles.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _authService = AuthService();

  bool _isLogin = true; // true = Login, false = Registro
  bool _isLoading = false;
  bool _obscurePassword = true; // <-- NUEVO: Estado para la contraseña

  void _submit() async {
    setState(() => _isLoading = true);

    final email = _emailController.text.trim();
    final password = _passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Por favor, rellena todos los campos')),
      );
      setState(() => _isLoading = false);
      return;
    }

    User? user;
    if (_isLogin) {
      user = await _authService.signIn(email, password);
    } else {
      user = await _authService.signUp(email, password);
    }
    if (!mounted) return;
    setState(() => _isLoading = false);

    if (user != null) {
      // Si el login es correcto, vamos a la app
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const MainScreen()),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Error: Revisa tus credenciales o prueba otro correo'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppStyles.background,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // const SizedBox(height: 40),
                Image.asset(
                  'assets/images/logo/logo_guitarmood.png',
                  height: 100,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) => const Icon(
                    Icons.music_note,
                    size: 80,
                    color: AppStyles.primary,
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  _isLogin ? 'Bienvenido de nuevo' : 'Crea tu cuenta',
                  style: AppStyles.titleLarge,
                ),
                const SizedBox(height: 40),

                // Campo de Email
                TextField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    labelText: 'Correo electrónico',
                    labelStyle: AppStyles.subtitle,
                    filled: true,
                    fillColor: AppStyles.surface,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                    prefixIcon: const Icon(
                      Icons.email,
                      color: AppStyles.primary,
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Campo de Contraseña (ACTUALIZADO)
                TextField(
                  controller: _passwordController,
                  obscureText: _obscurePassword, // <-- Usa el estado
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    labelText: 'Contraseña',
                    labelStyle: AppStyles.subtitle,
                    filled: true,
                    fillColor: AppStyles.surface,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                    prefixIcon: const Icon(
                      Icons.lock,
                      color: AppStyles.primary,
                    ),
                    // 👇 NUEVO: El botón del ojo 👇
                    suffixIcon: IconButton(
                      icon: Icon(
                        _obscurePassword
                            ? Icons.visibility_off
                            : Icons.visibility,
                        color: AppStyles.textLight,
                      ),
                      onPressed: () {
                        setState(() {
                          _obscurePassword = !_obscurePassword;
                        });
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 30),

                // Botón de Entrar/Registrar
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: _isLoading ? null : _submit,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppStyles.primary,
                      foregroundColor: AppStyles.background,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: _isLoading
                        ? const CircularProgressIndicator(
                            color: AppStyles.background,
                          )
                        : Text(
                            _isLogin ? 'Iniciar Sesión' : 'Registrarse',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                  ),
                ),
                const SizedBox(height: 16),

                // Botón para cambiar entre Login y Registro
                TextButton(
                  onPressed: () {
                    setState(() {
                      _isLogin = !_isLogin;
                    });
                  },
                  child: Text(
                    _isLogin
                        ? '¿No tienes cuenta? Regístrate aquí'
                        : '¿Ya tienes cuenta? Inicia sesión',
                    style: TextStyle(color: AppStyles.primary),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
