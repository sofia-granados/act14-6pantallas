import 'package:flutter/material.dart';

const Color purpleColor = Color(0xFF6A1B9A);
const Color orangeColor = Color(0xFFE67E22);

class Pagina3 extends StatefulWidget {
  const Pagina3({super.key});

  @override
  State<Pagina3> createState() => _Pagina3State();
}

class _Pagina3State extends State<Pagina3> {
  bool mostrarSubMenuPerro = false;

  @override
  Widget build(BuildContext context) {
    final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

    return Scaffold(
      key: scaffoldKey,
      backgroundColor: Colors.white,
      drawer: Drawer(
        child: Column(
          children: [
            const SizedBox(height: 60),
            const Text("choty's Pets", 
              style: TextStyle(color: purpleColor, fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            
            if (!mostrarSubMenuPerro) ...[
              _buildDrawerItem("Perro", () {
                setState(() { mostrarSubMenuPerro = true; });
              }, mostrarFlecha: true),
              _buildDrawerItem("Gato", () {}),
              _buildDrawerItem("Peces", () {}),
              _buildDrawerItem("Aves", () {}),
              _buildDrawerItem("Cuenta", () {
                Navigator.pushNamed(context, '/');
              }),
            ] else ...[
              ListTile(
                leading: const Icon(Icons.arrow_back, color: purpleColor),
                title: const Text("Volver", style: TextStyle(color: purpleColor, fontWeight: FontWeight.bold)),
                onTap: () {
                  setState(() { mostrarSubMenuPerro = false; });
                },
              ),
              const Divider(),
              _buildSubMenuItem("Alimento húmedo", onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/cuarta');
              }),
              _buildSubMenuItem("Alimento seco", onTap: () {}),
              _buildSubMenuItem("Accesorios", onTap: () {}),
              _buildSubMenuItem("Premios", onTap: () {}),
              _buildSubMenuItem("Salud y Bienestar", onTap: () {}),
            ],
          ],
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(scaffoldKey),
              _buildProductSection(), // Sección de productos con 2 imágenes
              const SizedBox(height: 20),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.0),
                child: Text("Busca x mascota", 
                  style: TextStyle(color: orangeColor, fontSize: 20, fontWeight: FontWeight.bold)),
              ),
              const SizedBox(height: 15),
              _buildPetGrid(), // Sección de animales con 4 imágenes
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  // --- SECCIÓN DE PRODUCTOS (2 IMÁGENES DIFERENTES) ---
  Widget _buildProductSection() {
    return Row(
      children: [
        _productCard(
          'https://raw.githubusercontent.com/sofia-granados/imagenes-para-flutter-6j-11-febrero-2026/refs/heads/main/pagina2.1.png', 
          "cordero negro alimento humedo en lata Para Perro 380G", 
          "\$99.00"
        ),
        _productCard(
          'https://raw.githubusercontent.com/sofia-granados/imagenes-para-flutter-6j-11-febrero-2026/refs/heads/main/pagina2.2.png', 
          "croquetas de carne para Perro marca premium 10 kg", 
          "\$139.00"
        ),
      ],
    );
  }

  // --- CUADRÍCULA DE ANIMALES (4 IMÁGENES DIFERENTES) ---
  Widget _buildPetGrid() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: GridView.count(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        crossAxisCount: 2,
        mainAxisSpacing: 20,
        crossAxisSpacing: 20,
        children: [
          _petCat('https://raw.githubusercontent.com/sofia-granados/imagenes-para-flutter-6j-11-febrero-2026/refs/heads/main/download%20(5).jpg', "Perros"),
          _petCat('https://raw.githubusercontent.com/sofia-granados/imagenes-para-flutter-6j-11-febrero-2026/refs/heads/main/10%20Hacks%20para%20NOOO%20quedarte%20dormida%20en%20clase%20y%20el%20trabajo.jpg', "Gatos"),
          _petCat('https://raw.githubusercontent.com/sofia-granados/imagenes-para-flutter-6j-11-febrero-2026/refs/heads/main/download%20(6).jpg', "Peces"),
          _petCat('https://raw.githubusercontent.com/sofia-granados/imagenes-para-flutter-6j-11-febrero-2026/refs/heads/main/ave.jpg', "Aves"),
        ],
      ),
    );
  }

  // --- WIDGETS DE SOPORTE ---
  Widget _productCard(String url, String desc, String price) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(10),
        height: 250,
        decoration: BoxDecoration(border: Border.all(color: Colors.black12)),
        child: Column(
          children: [
            Image.network(url, height: 100, fit: BoxFit.contain, 
              errorBuilder: (context, error, stack) => const Icon(Icons.pets, size: 50)),
            const SizedBox(height: 5),
            Expanded(child: Text(desc, style: const TextStyle(fontSize: 11), textAlign: TextAlign.center, maxLines: 4)),
            Text(price, style: const TextStyle(color: orangeColor, fontWeight: FontWeight.bold, fontSize: 16)),
          ],
        ),
      ),
    );
  }

  Widget _petCat(String url, String label) {
    return Column(
      children: [
        ClipOval(
          child: Image.network(url, width: 80, height: 80, fit: BoxFit.cover,
            errorBuilder: (context, error, stack) => const Icon(Icons.pets, size: 40)),
        ),
        const SizedBox(height: 5),
        Text(label, style: const TextStyle(color: orangeColor, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildHeader(GlobalKey<ScaffoldState> key) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                icon: const Icon(Icons.menu, color: purpleColor, size: 30),
                onPressed: () => key.currentState?.openDrawer(),
              ),
              RichText(text: const TextSpan(style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold), children: [
                TextSpan(text: "Chofy's ", style: TextStyle(color: purpleColor)),
                TextSpan(text: "Pets", style: TextStyle(color: orangeColor)),
              ])),
              const SizedBox(width: 30),
            ],
          ),
          const SizedBox(height: 15),
          _buildSearchBar(),
          const SizedBox(height: 5),
          const Text("inicio", style: TextStyle(color: orangeColor, fontSize: 18, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 40,
            padding: const EdgeInsets.symmetric(horizontal: 15),
            decoration: BoxDecoration(border: Border.all(color: orangeColor, width: 2), borderRadius: BorderRadius.circular(20)),
            child: const TextField(decoration: InputDecoration(hintText: 'Búsqueda', border: InputBorder.none)),
          ),
        ),
        const SizedBox(width: 10),
        const Icon(Icons.shopping_basket_outlined, color: purpleColor),
      ],
    );
  }

  Widget _buildDrawerItem(String title, VoidCallback onTap, {bool mostrarFlecha = true}) {
    return Container(
      decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: Colors.black12))),
      child: ListTile(
        title: Text(title, style: const TextStyle(color: orangeColor, fontSize: 18)),
        trailing: mostrarFlecha ? const Icon(Icons.arrow_forward, color: Colors.red) : null,
        onTap: onTap,
      ),
    );
  }

  Widget _buildSubMenuItem(String title, {required VoidCallback onTap}) {
    return Container(
      decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: Colors.black12))),
      child: ListTile(
        title: Text(title, style: const TextStyle(color: orangeColor, fontSize: 17)),
        onTap: onTap,
      ),
    );
  }
}