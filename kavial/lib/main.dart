// Importamos Flutter y las pantallas necesarias para la app.
import 'package:flutter/material.dart'; // Librería principal de Flutter para widgets visuales.
import 'package:kavial/screens/login_screen.dart'; // Pantalla de inicio de sesión.
import 'package:kavial/screens/register_screen.dart'; // Pantalla de registro.
import 'package:kavial/screens/home_screen.dart'; // Pantalla principal (inicio) de la app.

// Función principal, punto de entrada de toda app Flutter.
void main() {
  runApp(const MainApp()); // Ejecuta la app, pasando el widget raíz.
}

// Clase principal de la app. Es un StatelessWidget porque su contenido no cambia dinámicamente.
class MainApp extends StatelessWidget {
  const MainApp({
    super.key,
  }); // Constructor con llave opcional para identificación de widgets.

  @override
  Widget build(BuildContext context) {
    // MaterialApp es el contenedor general de toda la app. Define configuración global.
    return MaterialApp(
      debugShowCheckedModeBanner:
          false, // Oculta la etiqueta de "debug" en la esquina.
      theme: ThemeData(
        fontFamily: 'BebasNeue',
      ), // Definimos la fuente personalizada para toda la app.
      // Builder permite construir el contenido principal usando un contexto personalizado.
      home: Builder(
        builder:
            (context) => Scaffold(
              // Scaffold es el layout base que nos da una estructura visual: appbar, body, etc.
              body: Stack(
                fit:
                    StackFit
                        .expand, // El Stack ocupará todo el espacio disponible.
                children: [
                  // Imagen de fondo que cubre toda la pantalla.
                  const Image(
                    image: AssetImage('assets/images/trafic.png'),
                    fit:
                        BoxFit
                            .cover, // Hace que la imagen cubra todo el espacio sin deformarse.
                  ),

                  // Texto centrado en la pantalla, más o menos a la mitad (top: 400).
                  const Positioned(
                    top: 400,
                    left: 0,
                    right: 0,
                    child: Center(
                      child: Text(
                        'welcome drivers', // Texto de bienvenida.
                        style: TextStyle(
                          fontSize: 60,
                          color: Colors.black,
                          letterSpacing: 3, // Espaciado entre letras.
                        ),
                      ),
                    ),
                  ),

                  // BOTÓN: Iniciar como anónimo (va a HomeScreen)
                  Positioned(
                    bottom: 110, // Distancia desde el fondo de la pantalla.
                    left: 20,
                    right: 20,
                    child: ElevatedButton(
                      onPressed: () {
                        // Navega a la pantalla principal (HomeScreen) cuando se presiona el botón.
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder:
                                (_) =>
                                    const HomeScreen(), // Navegación hacia HomeScreen.
                          ),
                        );
                      },
                      // Estilo del botón: fondo blanco y texto negro.
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size(
                          150,
                          50,
                        ), // Tamaño mínimo del botón.
                        backgroundColor: Colors.orange,
                        elevation: 69,
                        shadowColor: Colors.orangeAccent,
                        foregroundColor: Colors.black,
                      ),
                      child: const Text('inicio de prubaw'),
                    ),
                  ),

                  // BOTÓN: Iniciar sesión (va a LoginScreen)
                  Positioned(
                    bottom: 40, // Ubicación más cerca del borde inferior.
                    left: 20, // Alineado a la izquierda.
                    child: ElevatedButton(
                      onPressed: () {
                        // Navega a la pantalla de login.
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder:
                                (_) =>
                                    const LoginScreen(), // Navegación hacia LoginScreen.
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size(150, 50),
                        backgroundColor:
                            Colors.orange, // Color naranja suave suave.
                        elevation: 60,
                        foregroundColor: Colors.black,
                        shadowColor:
                            Colors
                                .orangeAccent, // Sombra del botón, con un naranja suave
                      ),
                      child: const Text('Iniciar Sesión'),
                    ),
                  ),

                  // BOTÓN: Registrarse (va a RegisterScreen)
                  Positioned(
                    bottom:
                        40, // Igual que el botón de login, pero alineado a la derecha.
                    right: 20,
                    child: ElevatedButton(
                      onPressed: () {
                        // Navega a la pantalla de registro.
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder:
                                (_) =>
                                    const RegisterScreen(), // Navegación hacia RegisterScreen.
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size(150, 50),
                        backgroundColor: Colors.orange,
                        elevation: 60,
                        foregroundColor: Colors.black, // Texto gris oscuro.
                        shadowColor: Colors.orangeAccent,
                      ),
                      child: const Text('Registrarse'),
                    ),
                  ),
                ],
              ),
            ),
      ),
    );
  }
}
