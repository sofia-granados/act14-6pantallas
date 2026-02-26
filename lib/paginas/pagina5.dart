import 'package:flutter/material.dart';

const Color purpleColor = Color(0xFF6A1B9A);
const Color orangeColor = Color(0xFFE67E22);

class Pagina5 extends StatelessWidget {
  const Pagina5({super.key});

  @override
  Widget build(BuildContext context) {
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
              TextSpan(text: "Chofy's ", style: TextStyle(color: purpleColor)),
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
            // Buscador superior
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

            // Nombre del producto arriba de la imagen
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                "Royal Canin - Alimento Húmedo Para Perro Senior 385g",
                style: TextStyle(color: purpleColor, fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),

            // Imagen del Producto
            Center(
              child: Image.network(
                'https://raw.githubusercontent.com/sofia-granados/imagenes-para-flutter-6j-11-febrero-2026/refs/heads/main/pagina4.4.png',
                height: 250,
                fit: BoxFit.contain,
              ),
            ),

            const Divider(thickness: 1, color: Colors.black12),

            // Detalles del producto
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Royal Canin - Alimento Húmedo Para Perro Senior 385g",
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 5),
                  const Text("\$109.00",
                      style: TextStyle(color: orangeColor, fontSize: 22, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  const Text(
                    "Impuestos incluidos. Los gastos de envío se calculan en la pantalla de pago.",
                    style: TextStyle(fontSize: 12, color: Colors.black54),
                  ),
                  const SizedBox(height: 20),
                  
                  // Ficha técnica
                  _buildDetailRow("Código:", "RC42085"),
                  _buildDetailRow("Marca:", "Royal Canin"),
                  _buildDetailRow("Clasificación:", "Alimento húmedo"),
                ],
              ),
            ),

            // Barra inferior de botones (Cantidad y Agregar)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Row(
                children: [
                  // Selector de cantidad
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      border: Border.all(color: orangeColor),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      children: const [
                        Text("-", style: TextStyle(fontSize: 24, color: orangeColor)),
                        SizedBox(width: 15),
                        Text("1", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                        SizedBox(width: 15),
                        Text("+", style: TextStyle(fontSize: 20, color: orangeColor)),
                      ],
                    ),
                  ),
                  const SizedBox(width: 15),
                  
                  // --- BOTÓN AGREGAR AL CARRITO (CON NAVEGACIÓN) ---
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        Navigator.pushNamed(context, '/sexta');
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          border: Border.all(color: orangeColor),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text(
                          "Agregar al carrito",
                          textAlign: TextAlign.center,
                          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  // Función para crear las filas de Código, Marca, etc.
  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 5),
      child: RichText(
        text: TextSpan(
          style: const TextStyle(fontSize: 14, color: Colors.black),
          children: [
            TextSpan(text: "$label ", style: const TextStyle(fontWeight: FontWeight.bold)),
            TextSpan(text: value, style: const TextStyle(color: orangeColor, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}