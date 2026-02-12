import 'package:flutter/material.dart';
//reyes ximena 6i
void main() => runApp(const AppleMusic());

class AppleMusic extends StatelessWidget {
  const AppleMusic({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: "Apple Music",
      home: Canciones(),
      debugShowCheckedModeBanner: false,
    );
  }
} //fin de la clase AppleMusic

class Canciones extends StatelessWidget {
  const Canciones({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Apple Music Ximena",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: const Color(0xFFFFD1DC),
        elevation: 0,
        leading: const Icon(
          Icons.music_note,
          color: Colors.black,
        ),
        actions: const [
          Icon(Icons.library_music, color: Colors.black),
          SizedBox(width: 15),
          Icon(Icons.album, color: Colors.black),
          SizedBox(width: 15),
          Icon(Icons.queue_music, color: Colors.black),
          SizedBox(width: 10),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _buildGradientItem(
            title: 'Configuración',
            subtitle: 'Ajusta tus preferencias',
            icon: Icons.settings,
            colors: [Color(0xFFFFE5EC), Color(0xFFFFCAD4)],
          ),
          _buildGradientItem(
            title: 'Perfil',
            subtitle: 'Mira tus estadísticas',
            icon: Icons.person,
            colors: [Color(0xFFE0BBE4), Color(0xFFD5AAFF)],
          ),
          _buildGradientItem(
            title: 'Mensajes',
            subtitle: '3 mensajes nuevos',
            icon: Icons.message,
            colors: [Color(0xFFB5EAD7), Color(0xFFC7CEEA)],
          ),
          _buildGradientItem(
            title: 'Pagos',
            subtitle: 'Revisa tus facturas',
            icon: Icons.payment,
            colors: [Color(0xFFFFDAC1), Color(0xFFFFE5B4)],
          ),
          _buildGradientItem(
            title: 'Seguridad',
            subtitle: 'Tu cuenta está protegida',
            icon: Icons.shield,
            colors: [Color(0xFFD4F1F4), Color(0xFFA9DEF9)],
          ),
        ],
      ),
    );
  }

  Widget _buildGradientItem({
    required String title,
    required String subtitle,
    required IconData icon,
    required List<Color> colors,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        gradient: LinearGradient(
          colors: colors,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: ListTile(
        leading: Icon(icon, color: Colors.black),
        title: Text(
          title,
          style: const TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: const TextStyle(color: Colors.black),
        ),
      ),
    );
  }
} // fin clase Canciones
