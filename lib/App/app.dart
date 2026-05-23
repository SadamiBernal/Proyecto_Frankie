import 'package:flutter/material.dart';
import 'package:flutter_application_1/Navegador/navegador.dart';

class Frankie extends StatelessWidget {
  const Frankie({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Prueba 1',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const Navegador(),
    );
  }
}
