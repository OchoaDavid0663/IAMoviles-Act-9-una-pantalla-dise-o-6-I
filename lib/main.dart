import 'package:flutter/material.dart';

void main() => runApp(const Similares());

class Similares extends StatelessWidget {
  const Similares({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'App Firebase',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF021526),
        useMaterial3: true,
      ),
      home: const OpcionesInicio(),
    );
  }
}

class OpcionesInicio extends StatefulWidget {
  const OpcionesInicio({super.key});

  @override
  State<OpcionesInicio> createState() => _OpcionesInicioState();
}

class _OpcionesInicioState extends State<OpcionesInicio> {
  int _indiceActual = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
          onPressed: () {},
        ),

        centerTitle: true,
      ),

      body: SingleChildScrollView(
        child: Center( // Centra todo el contenido en pantallas anchas
          child: Column(
            children: [
              const SizedBox(height: 20),
              
              // IMAGEN CIRCULAR
              Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white10, width: 2),
                  image: const DecorationImage(
                    image: NetworkImage('https://raw.githubusercontent.com/OchoaDavid0663/IAMoviles-Act-9-una-pantalla-dise-o-6-I/refs/heads/main/Simi.png'),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              
              const SizedBox(height: 40),

              // BOTONES CON ANCHO LIMITADO
              _botonWeb(Icons.login, "Iniciar Sesión", const Color.fromARGB(255, 48, 153, 16)),
              _botonWeb(Icons.person_add, "Regístrate", const Color.fromARGB(255, 209, 42, 125)),
              _botonWeb(Icons.badge, "Empleado", const Color.fromARGB(255, 91, 27, 165)),
            ],
          ),
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _indiceActual,
        onTap: (index) => setState(() => _indiceActual = index),
        type: BottomNavigationBarType.fixed,
        backgroundColor: const Color(0xFF03346E),
        selectedItemColor: Colors.lightBlueAccent,
        unselectedItemColor: Colors.white38,
        items: const [
          
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Inicio'),
          BottomNavigationBarItem(icon: Icon(Icons.location_on), label: 'Ubicación'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Perfil'),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: 'Carrito'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Config.'),
        ],
      ),
    );
  }

  // Widget optimizado para Web
  Widget _botonWeb(IconData icono, String texto, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: ConstrainedBox(
        // AQUÍ ESTÁ EL TRUCO: El botón nunca medirá más de 300px de ancho
        constraints: const BoxConstraints(maxWidth: 300), 
        child: ElevatedButton.icon(
          style: ElevatedButton.styleFrom(
            minimumSize: const Size(double.infinity, 45), 
            backgroundColor: color,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
            elevation: 4,
          ),
          icon: Icon(icono, size: 18),
          label: Text(texto, style: const TextStyle(fontSize: 14)),
          onPressed: () {},
        ),
      ),
    );
  }
}