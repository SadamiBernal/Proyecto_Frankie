import 'package:flutter/material.dart';
import 'package:flutter_application_1/Pantallas/calendario.dart';
import 'package:flutter_application_1/Pantallas/correo.dart';
import 'package:flutter_application_1/Pantallas/principal.dart';
import 'package:flutter_application_1/Pantallas/ubicacion.dart';
import 'package:flutter_application_1/pantallas/calculadora.dart';

class Navegador extends StatefulWidget {
  const Navegador({super.key});

  @override
  State<Navegador> createState() => _NavegadorState();
}

class _NavegadorState extends State<Navegador> {
  Widget _cuerpo = const Correo(titulo: "Pantalla Principal");
  final List<Widget> _pantallas = [];
  int _indicePantalla = 0;

  void _cambiaPantalla(int value) {
    setState(() {
      _indicePantalla = value;
      _cuerpo = _pantallas[_indicePantalla];
    });
  }

  @override
  void initState() {
    _pantallas.add(const Principal(titulo: "pantalla principal"));
    _pantallas.add(const Correo(titulo: "correo"));
    _pantallas.add(const calculadora(titulo: "calculadora"));
    _pantallas.add(calendar(titulo: "calendario"));
    _pantallas.add(Ubicacion(titulo: "ubicacion",));
    _cuerpo = _pantallas[_indicePantalla];
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _cuerpo,
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.shifting,
        currentIndex: _indicePantalla,
        onTap: _cambiaPantalla,

        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "principal",backgroundColor: const Color.fromARGB(255, 237, 166, 243)
          ),
          BottomNavigationBarItem(icon: Icon(Icons.mail), label: "Correo", backgroundColor: const Color.fromARGB(255, 231, 106, 183)),
          BottomNavigationBarItem(
            icon: Icon(Icons.calculate),
            label: "calculadora", backgroundColor: const Color.fromARGB(255, 165, 22, 170)
          ),
          BottomNavigationBarItem(icon: Icon(Icons.calendar_month), label: "calendario",backgroundColor: const Color.fromARGB(255, 130, 2, 134)),
          BottomNavigationBarItem(icon: Icon(Icons.location_on), label: "ubicación",backgroundColor: const Color.fromARGB(255, 105, 8, 97))
        ],
      ),
    );
  }
}
