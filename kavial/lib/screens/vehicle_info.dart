// Importamos el paquete principal de Flutter para construir interfaces visuales.
import 'package:flutter/material.dart';

// Creamos una clase llamada VehicleInfoScreen, que representa una pantalla de la app.
// Es un StatelessWidget porque no necesita guardar ni cambiar información con el tiempo.
class VehicleInfoScreen extends StatelessWidget {
  const VehicleInfoScreen({
    super.key,
  }); // Constructor con una clave opcional para identificar el widget.

  @override
  Widget build(BuildContext context) {
    // Este método devuelve el contenido visual de la pantalla.
    return Scaffold(
      // AppBar es la barra superior de la pantalla, como un encabezado.
      appBar: AppBar(
        title: const Text(
          'Información del Vehículo',
        ), // Título que aparece en la barra.
        backgroundColor: Colors.black, // Fondo negro para el AppBar.
      ),

      // El cuerpo (body) es lo que se muestra debajo del AppBar.
      body: Container(
        // Le agregamos un fondo decorativo usando BoxDecoration.
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage(
              'assets/images/trafic.png',
            ), // Imagen que usamos de fondo.
            fit:
                BoxFit
                    .cover, // Hace que la imagen cubra toda el área del contenedor.
          ),
        ),

        // El contenido que aparece sobre la imagen de fondo.
        child: const Center(
          child: Text(
            'Pantalla de información SOAT/Tecno', // Mensaje informativo (puede reemplazarse luego con datos reales).
            style: TextStyle(
              color:
                  Colors.white, // Color del texto blanco (para que resalte sobre la imagen).
              fontSize: 24, // Tamaño grande del texto.
            ),
          ),
        ),
      ),
    );
  }
}
