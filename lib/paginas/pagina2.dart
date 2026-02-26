import 'package:flutter/material.dart';

const Color purpleColor = Color(0xFF6A1B9A);
const Color orangeColor = Color(0xFFE67E22);

class Pagina2 extends StatelessWidget {
  const Pagina2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeaderMini(),
                  const SizedBox(height: 15),
                  _buildMiniSearchBar(),
                  const SizedBox(height: 15),
                  const Text("Historial productos", 
                    style: TextStyle(color: orangeColor, fontSize: 18, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
            Expanded(
  child: GridView.count(
    crossAxisCount: 2,
    children: [
      // Puedes cambiar estos enlaces por los tuyos de GitHub
      _productItem('https://raw.githubusercontent.com/sofia-granados/imagenes-para-flutter-6j-11-febrero-2026/refs/heads/main/pagina1.png', "Lata"),
      _productItem('https://raw.githubusercontent.com/sofia-granados/imagenes-para-flutter-6j-11-febrero-2026/refs/heads/main/pagina1.2.png', "Bolsa"),
      _productItem('https://raw.githubusercontent.com/sofia-granados/imagenes-para-flutter-6j-11-febrero-2026/refs/heads/main/pagina1.3.png', "Pescado"),
      _productItem('https://raw.githubusercontent.com/sofia-granados/imagenes-para-flutter-6j-11-febrero-2026/refs/heads/main/pagina1.4.png', "croquetas"),
      _productItem('https://raw.githubusercontent.com/sofia-granados/imagenes-para-flutter-6j-11-febrero-2026/refs/heads/main/pagina1.5.png', "Bolsa 2"),
    ],
  ),
),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: InkWell(
                onTap: () => Navigator.pushNamed(context, '/tercera'),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    border: Border.all(color: orangeColor, width: 2), 
                    borderRadius: BorderRadius.circular(20)
                  ),
                  child: const Text("inicio", 
                    textAlign: TextAlign.center, 
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _productItem(String url, String label) {
    return Container(
      decoration: BoxDecoration(border: Border.all(color: Colors.black12, width: 0.5)),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.network(url, width: 80, height: 80, fit: BoxFit.contain,
            errorBuilder: (context, error, stack) => const Icon(Icons.pets, size: 50, color: Colors.grey),
          ),
          const SizedBox(height: 8),
          Text(label, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }

  Widget _buildHeaderMini() {
    return Row( 
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        RichText(text: const TextSpan(style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold), children: [
          TextSpan(text: "Chofy's ", style: TextStyle(color: purpleColor)),
          TextSpan(text: "Pets", style: TextStyle(color: orangeColor)),
        ])),
        const Icon(Icons.menu, color: purpleColor),
      ],
    );
  }

  Widget _buildMiniSearchBar() {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 40,
            padding: const EdgeInsets.only(left: 15),
            decoration: BoxDecoration(border: Border.all(color: orangeColor, width: 2), borderRadius: BorderRadius.circular(10)),
            child: const Align(alignment: Alignment.centerLeft, child: Text("Búsqueda", style: TextStyle(color: Colors.black54))),
          ),
        ),
        const SizedBox(width: 10),
        const Icon(Icons.shopping_basket_outlined, color: purpleColor),
      ],
    );
  }
}