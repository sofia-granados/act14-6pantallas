import 'package:flutter/material.dart';
import 'package:myapp/paginas/pagina1.dart';
import 'package:myapp/paginas/pagina2.dart';
import 'package:myapp/paginas/pagina3.dart';
import 'package:myapp/paginas/pagina4.dart';
import 'package:myapp/paginas/pagina5.dart';
import 'package:myapp/paginas/pagina6.dart';

void main() {
  runApp(const MiAppGranados());
}

class MiAppGranados extends StatelessWidget {
  const MiAppGranados({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Navegación 6J',
      initialRoute: '/',
      routes: {
        '/': (context) => const Pagina1(),
        '/segunda': (context) => const Pagina2(),
        '/tercera': (context) => const Pagina3(),
        '/cuarta': (context) => const Pagina4(),
        '/quinta': (context) => const Pagina5(),
        '/sexta': (context) => const Pagina6(),
      },
    );
  }
}