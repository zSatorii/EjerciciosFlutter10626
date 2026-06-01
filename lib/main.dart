import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Ejercicio Flutter',
      home: ColorBack(),
    );
  }
}

class Asistencia extends StatefulWidget {
  const Asistencia({super.key});

  @override
  State<Asistencia> createState() => _AsistenciaState();
}

class _AsistenciaState extends State<Asistencia> {
  int asistentes = 0;
  String tituloEvento = 'Evento';

  void ingresoPersona() {
    setState(() {
      asistentes++;
    });
  }

  void salioPersona() {
    setState(() {
      if (asistentes > 0) {
        asistentes--;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Contador de Asistencia'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                tituloEvento,
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 30),
              Text(
                'Asistentes: $asistentes',
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.w700),
              ),
              SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: salioPersona,
                    child: Text('Salió persona'),
                  ),
                  SizedBox(width: 16),
                  ElevatedButton(
                    onPressed: ingresoPersona,
                    child: Text('Ingresó persona'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ColorBack extends StatefulWidget {
  const ColorBack({super.key});

  @override
  State<ColorBack> createState() => _ColorBackState();
}

class _ColorBackState extends State<ColorBack> {
  Color colorBack = Colors.blue;

  void cambiarAzul() {
    setState(() {
      colorBack = Colors.blue;
    });
  }

  void cambiarVerde() {
    setState(() {
      colorBack = Colors.green;
    });
  }

  void cambiarNaranja() {
    setState(() {
      colorBack = Colors.orange;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Selector de color de fondo'),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
      ),
      backgroundColor: colorBack,
      body: Center( 
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Presiona un botón para cambiar el fondo',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              SizedBox(height: 40),
              ElevatedButton(
                onPressed: cambiarAzul,
                child: Text('Azul'),
              ),
              SizedBox(height: 12),
              ElevatedButton(
                onPressed: cambiarVerde,
                child: Text('Verde'),
              ),
              SizedBox(height: 12),
              ElevatedButton(
                onPressed: cambiarNaranja,
                child: Text('Naranja'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
