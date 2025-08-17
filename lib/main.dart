import 'package:flutter/material.dart';
import 'dart:async';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(RelojTemucoApp());
}

class RelojTemucoApp extends StatelessWidget {
  const RelojTemucoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Reloj Temuco',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: Color(0xFF4E342E),
        appBarTheme: AppBarTheme(
          backgroundColor: Color(0xFF6D4C41),
        ),
        textTheme: TextTheme(
          bodyLarge: TextStyle(color: Colors.white),
        ),
      ),
      home: RelojTemuco(),
    );
  }
}

class RelojTemuco extends StatefulWidget {
  const RelojTemuco({super.key});

  @override
  _RelojTemucoState createState() => _RelojTemucoState();
}

class _RelojTemucoState extends State<RelojTemuco> {
  late String horaActual;
  late Timer timer;

  final Map<String, String> presidentes = {
    'Gabriel Boric': 'Chile',
    'Luiz Inácio Lula da Silva': 'Brasil',
    'Gustavo Petro': 'Colombia',
    'Andrés Manuel López Obrador': 'México',
    'Javier Milei': 'Argentina',
    'Luis Arce': 'Bolivia',
    'Daniel Noboa': 'Ecuador',
    'Santiago Peña': 'Paraguay',
    'Rodrigo Chaves': 'Costa Rica',
    'Xiomara Castro': 'Honduras',
    'Nayib Bukele': 'El Salvador',
    'Alejandro Giammattei': 'Guatemala',
    'José Raúl Mulino': 'Panamá',
    'Luis Abinader': 'República Dominicana',
  };

  @override
  void initState() {
    super.initState();
    horaActual = _obtenerHoraTemuco();
    timer = Timer.periodic(Duration(seconds: 1), (Timer t) {
      setState(() {
        horaActual = _obtenerHoraTemuco();
      });
    });
  }

  String _obtenerHoraTemuco() {
    final ahora = DateTime.now().toUtc().subtract(Duration(hours: 4));
    final nombreDia = _nombreDelDia(ahora.weekday);
    final lunaLlena = _diasParaLunaLlena(ahora);
    return "$nombreDia\n${horaFormateada(ahora)}\nUbicación: Temuco, Chile\nFaltan $lunaLlena días para la próxima luna llena";
  }

  String horaFormateada(DateTime dt) =>
      "${_dosDigitos(dt.hour)}:${_dosDigitos(dt.minute)}:${_dosDigitos(dt.second)}";

  String _dosDigitos(int n) => n.toString().padLeft(2, '0');

  String _nombreDelDia(int weekday) {
    const dias = [
      'Lunes', 'Martes', 'Miércoles', 'Jueves', 'Viernes', 'Sábado', 'Domingo'
    ];
    return dias[weekday - 1];
  }

  int _diasParaLunaLlena(DateTime hoy) {
    final ultimaLunaLlena = DateTime(2025, 8, 19);
    final siguiente = ultimaLunaLlena.add(Duration(days: 29));
    return siguiente.difference(hoy).inDays;
  }

  void _abrirFahuno() async {
    final url = Uri.parse('https://www.fahuno.cl');
    if (await canLaunchUrl(url)) {
      await launchUrl(url, webOnlyWindowName: '_self');
    }
  }

  @override
  void dispose() {
    timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Reloj Temuco')),
      body: Column(
        children: [
          Expanded(
            flex: 2,
            child: Center(
              child: Text(
                horaActual,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 20),
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: ListView.builder(
              itemCount: presidentes.length,
              itemBuilder: (context, index) {
                final nombre = presidentes.keys.elementAt(index);
                final pais = presidentes[nombre]!;
                return ListTile(
                  title: Text(nombre),
                  subtitle: Text(pais),
                  trailing: Icon(Icons.public),
                );
              },
            ),
          ),
          ElevatedButton(
            onPressed: _abrirFahuno,
            child: Text('Abrir Fahuno'),
          ),
          SizedBox(height: 20),
        ],
      ),
    );
  }
}