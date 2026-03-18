import 'package:flutter/material.dart';

void main() {
  runApp(const PetcoApp());
}

class PetcoApp extends StatelessWidget {
  const PetcoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Petco App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const PetcoHomePage(),
    );
  }
}

class PetcoHomePage extends StatelessWidget {
  const PetcoHomePage({super.key});

  final List<Map<String, String>> tarjetasData = const [
    {
      'imagen': 'https://raw.githubusercontent.com/RolandoLimones/misimagenesPetco/refs/heads/main/cachoro.jpg',
      'titulo': 'Alimentos',
      'texto': 'Sección para comprar alimentos de mascota a domicilio',
    },
    {
      'imagen': 'https://raw.githubusercontent.com/RolandoLimones/misimagenesPetco/refs/heads/main/collar.jpeg',
      'titulo': 'Ropa',
      'texto': 'Sección para comprar accesorios y ropa de mascota',
    },
    {
      'imagen': 'https://raw.githubusercontent.com/RolandoLimones/misimagenesPetco/refs/heads/main/green-iguana.jpg',
      'titulo': 'Mascotas',
      'texto': 'Aquí están los animales disponibles en la tienda',
    },
    {
      'imagen': 'https://raw.githubusercontent.com/RolandoLimones/misimagenesPetco/refs/heads/main/sonido.jpg',
      'titulo': 'Juguetes',
      'texto': 'Cualquier tipo de juguete para todas las mascotas',
    },
    {
      'imagen': 'https://raw.githubusercontent.com/RolandoLimones/misimagenesPetco/refs/heads/main/pulgas.jpeg',
      'titulo': 'Medicamentos',
      'texto': 'Para comprar medicina que no necesite prescripción medica.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Petco App',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 20.0),
        child: ListView.builder(
          itemCount: tarjetasData.length,
          itemBuilder: (context, index) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 16.0),
              child: PetcoCard(
                imagenUrl: tarjetasData[index]['imagen']!,
                titulo: tarjetasData[index]['titulo']!,
                texto: tarjetasData[index]['texto']!,
              ),
            );
          },
        ),
      ),
    );
  }
}

class PetcoCard extends StatelessWidget {
  final String imagenUrl;
  final String titulo;
  final String texto;

  const PetcoCard({
    super.key,
    required this.imagenUrl,
    required this.titulo,
    required this.texto,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity, // Ocupa casi todo el ancho
      decoration: BoxDecoration(
        color: Colors.white, 
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.5),
            spreadRadius: 2,
            blurRadius: 8,
            offset: const Offset(0, 3), // Sombra hacia abajo
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          children: [
            // Primera columna: Imagen
            ClipRRect(
              borderRadius: BorderRadius.circular(12.0),
              child: Image.network(
                imagenUrl,
                width: 100,
                height: 100,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: 100,
                    height: 100,
                    color: Colors.grey[300],
                    child: const Icon(
                      Icons.broken_image,
                      color: Colors.grey,
                    ),
                  );
                },
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return Container(
                    width: 100,
                    height: 100,
                    color: Colors.grey[200],
                    child: const Center(
                      child: CircularProgressIndicator(),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(width: 16.0), // Espacio entre columnas
            // Segunda columna: Texto
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Primera fila: Título en negritas
                  Text(
                    titulo,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8.0), // Espacio entre filas
                  // Segunda fila: Texto normal
                  Text(
                    texto,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}