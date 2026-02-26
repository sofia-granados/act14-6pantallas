import 'package:flutter/material.dart';

const Color purpleColor = Color(0xFF6A1B9A);
const Color orangeColor = Color(0xFFE67E22);

class Pagina1 extends StatelessWidget {
  const Pagina1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              _buildHeader(),
              const SizedBox(height: 20),
              _buildSearchBar(),
              const SizedBox(height: 30),
              const Icon(Icons.account_circle_outlined, size: 100, color: Colors.black87),
              const SizedBox(height: 10),
              Expanded(
                child: ListView(
                  children: [
                    _item("Sofia Granados Sanchez", orangeColor, true),
                    _item("Historial de Pedidos", orangeColor, false),
                    _item("Favoritos", orangeColor, false),
                    _item("Historia de Productos", orangeColor, false, onTap: () {
                      Navigator.pushNamed(context, '/segunda');
                    }),
                    const SizedBox(height: 20),
                    _item("¿Cerrar sesión?", Colors.black, false, isLast: true),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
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

  Widget _buildSearchBar() {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 45,
            padding: const EdgeInsets.symmetric(horizontal: 15),
            decoration: BoxDecoration(border: Border.all(color: orangeColor), borderRadius: BorderRadius.circular(25)),
            child: const TextField(decoration: InputDecoration(hintText: 'Búsqueda', border: InputBorder.none)),
          ),
        ),
        const SizedBox(width: 10),
        const Icon(Icons.shopping_basket_outlined, color: purpleColor),
      ],
    );
  }

  Widget _item(String text, Color color, bool bold, {VoidCallback? onTap, bool isLast = false}) {
    return ListTile(
      onTap: onTap,
      title: Text(text, style: TextStyle(color: color, fontWeight: bold ? FontWeight.bold : FontWeight.normal, decoration: isLast ? TextDecoration.underline : null)),
      shape: const Border(bottom: BorderSide(color: Colors.black12)),
    );
  }
}