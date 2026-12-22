import 'package:flutter/material.dart';

void main() {
  runApp(const PruebaRojoAzulApp());
}

class PruebaRojoAzulApp extends StatelessWidget {
  const PruebaRojoAzulApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Prueba rojo y azul',
      home: PantallaPrincipal(),
    );
  }
}

class PantallaPrincipal extends StatefulWidget {
  const PantallaPrincipal({super.key});

  @override
  State<PantallaPrincipal> createState() => _PantallaPrincipalState();
}

class _PantallaPrincipalState extends State<PantallaPrincipal> {
  bool fondoAzul = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: fondoAzul ? Colors.blue : Colors.red,
      body: Center(
        child: GestureDetector(
          onTap: () {
            setState(() {
              fondoAzul = !fondoAzul;
            });
          },
          child: const Padding(
            padding: EdgeInsets.all(32),
            child: Text(
              'azul',
              style: TextStyle(
                color: Colors.white,
                fontSize: 42,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
