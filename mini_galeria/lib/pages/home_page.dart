// Importa la librería principal de Flutter para widgets y UI
import 'package:flutter/material.dart';  

// Importa el archivo donde están los datos de las imágenes (lista de URLs)
import 'package:mini_galeria/data/images_data.dart';  

// Importa la página de detalle de cada imagen
import 'package:mini_galeria/pages/image_page.dart';  

// Define la clase HomePage que es un widget sin estado
class HomePage extends StatelessWidget {  
  // Constructor constante de la clase HomePage
  const HomePage({  
    Key? key,  // Recibe una clave opcional para el widget
  }) : super(key: key);  // Llama al constructor de la clase padre

  @override
  Widget build(BuildContext context) {  // Método build que construye la UI
    return Scaffold(  // Scaffold provee la estructura básica de la pantalla
        appBar: AppBar(  // Barra superior de la aplicación
          title: const Text('Galería de imágenes'),  // Título de la AppBar
          backgroundColor: Colors.black,  // Color de fondo de la AppBar
        ),
        body: GridView.extent(  // GridView con ancho máximo por celda
          maxCrossAxisExtent: 150,  // Ancho máximo de cada celda en píxeles
          padding: const EdgeInsets.all(4),  // Espaciado interno del grid
          mainAxisSpacing: 4,  // Espacio vertical entre celdas
          crossAxisSpacing: 4,  // Espacio horizontal entre celdas
          children: _imagesList(context),  // Lista de widgets que se mostrarán
        ));
  }

  // Método privado que genera la lista de widgets de imágenes
  List<Widget> _imagesList(BuildContext context) {  
    List<Widget> imagesWidgetsList = [];  // Lista vacía para almacenar widgets

    // Recorre cada URL de imagen en la lista 'images'
    for (var image in images) {  
      // Agrega un widget GestureDetector por cada imagen
      imagesWidgetsList.add(GestureDetector(  
        onTap: () {  // Función que se ejecuta al tocar la imagen
          Navigator.push(  // Navega a otra página
              context,
              MaterialPageRoute(
                  builder: (context) => SecondPage(image: image))); // Pasa la imagen a la segunda página
        },
        // Hero permite animación de transición entre pantallas
        child: Hero(
          tag: image,  // Tag único que identifica la animación de la imagen
          child: Image.network(  // Carga la imagen desde la URL
            image,  // URL de la imagen
            fit: BoxFit.cover,  // Ajusta la imagen para cubrir la celda
          ),
        ),
      ));
    }

    return imagesWidgetsList;  // Devuelve la lista completa de widgets
  }
}