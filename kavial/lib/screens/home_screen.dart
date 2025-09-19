// Importamos los paquetes necesarios
import 'package:flutter/material.dart';
import 'package:kavial/screens/driver_home_screen.dart';
import 'package:kavial/screens/google_maps.dart';
import 'package:kavial/screens/soat_tecno.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //  AppBar principal de la pantalla
      appBar: AppBar(
        title: const Text('Bienvenidos'),
        centerTitle: true,
        backgroundColor: Colors.orange,
      ),

      //  Menú lateral izquierdo (drawer tradicional)
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: const [
            DrawerHeader(
              decoration: BoxDecoration(color: Color.fromARGB(255, 0, 0, 0)),
              child: Text(
                'Menú Principal',
                style: TextStyle(
                  color: Color.fromARGB(255, 236, 202, 202),
                  fontSize: 34,
                ),
              ),
            ),
            ListTile(
              leading: Icon(Icons.home, color: Colors.black),
              title: Text('Inicio', style: TextStyle(color: Colors.black)),
            ),
            ListTile(leading: Icon(Icons.person), title: Text('Perfil')),
            ListTile(
              leading: Icon(Icons.settings),
              title: Text('Configuraciones'),
            ),
            ListTile(leading: Icon(Icons.logout), title: Text('Cerrar sesión')),
          ],
        ),
      ),

      //  Menú lateral derecho (endDrawer)
      endDrawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: Colors.orange),
              child: Text(
                'Opciones',
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),
            ListTile(
              leading: Icon(Icons.map),
              title: Text('Google Maps'),
              onTap: () {
                //Cerramos el menú
                Navigator.pop(context);

                //Navegamos a GoogleMapsScreen
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const GoogleMapsScreen()),
                );
              },
            ),

            ListTile(
              leading: Icon(Icons.search_rounded),
              title: Text('Verificar documentos'),
              onTap: () {
                //Cerramos el menú
                Navigator.pop(context);

                //Navegamos a SoattecnopagerouteScreen
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const SoatTecnomecanicaPage(),
                  ),
                );
              },
            ),
          ],
        ),
      ),

      // Cuerpo principal
      body: Stack(
        children: [
          //  Contenido principal al centro
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  '¡Bienvenido a Kavial!',
                  style: TextStyle(fontSize: 50, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 50),

                const Text(
                  'Aquí empezará tu experiencia como conductor.',
                  style: TextStyle(
                    fontSize: 30,
                    color: Color.fromARGB(255, 143, 137, 137),
                  ),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 50),

                //  Botón que lleva a la pantalla principal del conductor
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const DriverHomeScreen(),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                    foregroundColor: Colors.black,
                    shadowColor: Colors.orangeAccent,
                    elevation: 60,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(60),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 50,
                      vertical: 18,
                    ),
                  ),
                  child: const Text(
                    'Comenzar',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ),

                const SizedBox(height: 30),

                //  Botón para volver a la pantalla anterior
                ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                    foregroundColor: Colors.black,
                    shadowColor: Colors.orangeAccent,
                    elevation: 60,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(60),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 50,
                      vertical: 18,
                    ),
                  ),
                  child: const Text('Volver al inicio'),
                ),
              ],
            ),
          ),

          //  Flechita lateral al borde derecho que abre el menú lateral derecho
          Align(
            alignment:
                Alignment
                    .centerRight, // Centrada verticalmente y pegada a la derecha
            child: Builder(
              builder:
                  (context) => Container(
                    margin: const EdgeInsets.only(right: 0),
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back_ios),
                      color: Colors.orangeAccent,
                      onPressed: () {
                        // Abre el endDrawer
                        Scaffold.of(context).openEndDrawer();
                      },
                    ),
                  ),
            ),
          ),
        ],
      ),
    );
  }
}
