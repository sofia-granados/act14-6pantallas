import 'package:flutter/material.dart';

const Color purpleColor = Color(0xFF6A1B9A);
const Color orangeColor = Color(0xFFE67E22);

class Pagina4 extends StatelessWidget {
  const Pagina4({super.key});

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
            // Buscador superior
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Row(
                children: [
                  Expanded(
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
                          border: InputBorder.none
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  const Icon(Icons.shopping_basket_outlined, color: purpleColor),
                ],
              ),
            ),

            // Títulos y Breadcrumbs (Migajas de pan)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Perros - Alimentos húmedos", 
                    style: TextStyle(color: orangeColor, fontSize: 18, fontWeight: FontWeight.bold)
                  ),
                  const SizedBox(height: 5),
                  const Text(
                    "inicio > todas las colecciones > perros > Alimento húmedo", 
                    style: TextStyle(color: orangeColor, fontSize: 11, fontWeight: FontWeight.w500)
                  ),
                ],
              ),
            ),

            const SizedBox(height: 15),

            // Cuadrícula de Productos
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              childAspectRatio: 0.65, 
              children: [
                _buildProductItem(
                  context,
                  'https://raw.githubusercontent.com/sofia-granados/imagenes-para-flutter-6j-11-febrero-2026/refs/heads/main/pagina4.1.png', 
                  "ProPlan - Alimento húmedo para perro adulto receta Pollo Pouch 85G", 
                  "\$36.00",
                  onTap: () {} // Sin acción por ahora
                ),
                _buildProductItem(
                  context,
                  'https://raw.githubusercontent.com/sofia-granados/imagenes-para-flutter-6j-11-febrero-2026/refs/heads/main/pagina4.2.png', 
                  "ProPlan - Alimento húmedo para perro adulto sensible, Salmón y arroz 368G", 
                  "\$88.00",
                  onTap: () {}
                ),
                _buildProductItem(
                  context,
                  'https://raw.githubusercontent.com/sofia-granados/imagenes-para-flutter-6j-11-febrero-2026/refs/heads/main/pagina4.3.png', 
                  "Hill's Science Diet - Alimento húmedo en lata para perro Senior Small Paws 7 1.44G", 
                  "\$60.00",
                  onTap: () {}
                ),
                // PRODUCTO DE ROYAL CANIN QUE LLEVA A LA PAGINA 5
                _buildProductItem(
                  context,
                  'https://raw.githubusercontent.com/sofia-granados/imagenes-para-flutter-6j-11-febrero-2026/refs/heads/main/pagina4.4.png', 
                  "Royal Canin - Alimento húmedo para perro Senior 385G", 
                  "\$109.00",
                  onTap: () {
                    Navigator.pushNamed(context, '/quinta');
                  }
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Widget para cada cuadro de producto
  Widget _buildProductItem(BuildContext context, String url, String title, String price, {required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(border: Border.all(color: Colors.black12)),
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            Image.network(
              url, 
              height: 100, 
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) => const Icon(Icons.pets, size: 50, color: Colors.grey),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: Text(
                title, 
                style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
                textAlign: TextAlign.left,
                maxLines: 4,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                price, 
                style: const TextStyle(color: orangeColor, fontSize: 18, fontWeight: FontWeight.bold)
              ),
            ),
          ],
        ),
      ),
    );
  }
}