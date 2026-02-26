import 'package:flutter/material.dart';

const Color purpleColor = Color(0xFF6A1B9A);
const Color orangeColor = Color(0xFFE67E22);

class Pagina6 extends StatelessWidget {
  const Pagina6({super.key});

  @override
  Widget build(BuildContext context) {
    const String imgProduct = 'https://raw.githubusercontent.com/sofia-granados/imagenes-para-flutter-6j-11-febrero-2026/refs/heads/main/pagina4.4.png';

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: purpleColor),
          onPressed: () => Navigator.pop(context),
        ),
        title: RichText(
          text: const TextSpan(
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            children: [
              TextSpan(text: "Choty's ", style: TextStyle(color: purpleColor)),
              TextSpan(text: "Pets", style: TextStyle(color: orangeColor)),
            ],
          ),
        ),
        actions: const [
          Icon(Icons.person_outline, color: purpleColor, size: 30),
          SizedBox(width: 10),
          Icon(Icons.menu, color: purpleColor, size: 30),
          SizedBox(width: 15),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Buscador
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Container(
                height: 45,
                padding: const EdgeInsets.symmetric(horizontal: 15),
                decoration: BoxDecoration(
                  border: Border.all(color: orangeColor, width: 2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const TextField(
                  decoration: InputDecoration(
                    hintText: 'Búsqueda',
                    border: InputBorder.none,
                    suffixIcon: Icon(Icons.shopping_basket_outlined, color: purpleColor),
                  ),
                ),
              ),
            ),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                "Pre-Carrito",
                style: TextStyle(color: orangeColor, fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ),

            const SizedBox(height: 20),

            // Sección del producto en el pre-carrito
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Imagen del producto
                  Image.network(imgProduct, width: 120, height: 150, fit: BoxFit.contain),
                  const SizedBox(width: 15),
                  // Detalles y selector de cantidad
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Royal Canin - Alimento húmedo para perro adulto Senior 385g",
                          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                        ),
                        const SizedBox(height: 10),
                        // Selector de cantidad + 1 -
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          decoration: BoxDecoration(
                            border: Border.all(color: orangeColor),
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: const [
                              Text("+", style: TextStyle(fontSize: 20, color: orangeColor)),
                              SizedBox(width: 15),
                              Text("1", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                              SizedBox(width: 15),
                              Text("-", style: TextStyle(fontSize: 20, color: orangeColor)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 40),

            // Mensaje de confirmación
            const Center(
              child: Text(
                "Asegúrate de agregar si todo\nesto bien",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),

            const SizedBox(height: 30),

            // Botones Cancelar y Aceptar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  Expanded(
                    child: _buildButton("Cancelar", () => Navigator.pop(context)),
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    child: _buildButton("Aceptar", () {
                      // Aquí podrías guardar la lógica del carrito
                    }),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Botón Ver Carrito
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: SizedBox(
                width: double.infinity,
                child: _buildButton("Ver carrito", () {
                   // Navegación a la página final del carrito
                }),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget de apoyo para crear los botones con bordes redondeados naranjas
  Widget _buildButton(String text, VoidCallback onPressed) {
    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        side: const BorderSide(color: orangeColor, width: 2),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        padding: const EdgeInsets.symmetric(vertical: 12),
      ),
      child: Text(
        text,
        style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 16),
      ),
    );
  }
}