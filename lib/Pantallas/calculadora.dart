import 'package:flutter/material.dart';

class calculadora extends StatefulWidget {
  const calculadora({super.key, required this.titulo});

  final String titulo;

  @override
  State<calculadora> createState() => _calculadoraState();
}

class _calculadoraState extends State<calculadora> {
  final TextEditingController _pantallaCalculadora = TextEditingController(
    text: "0",
  );
  final TextEditingController _pantallaAnterior = TextEditingController(
    text: "",
  );
  String _operacion = "";
  double _valorActual = 0;
  double _valorAnterior = 0;
  List<dynamic> simbolosBotones = [
    [7, 8, 9, "+"],
    [4, 5, 6, "-"],
    [1, 2, 3, "*"],
    ["=", 0, ".", "/"],
  ];

  double opera(String operador) {
    switch (operador) {
      case "+":
        return _valorAnterior + _valorActual;

      case "-":
        return _valorAnterior - _valorActual;

      case "*":
        return _valorAnterior * _valorActual;

      case "/":
        return _valorAnterior / _valorActual;

      default:
        return _valorActual.toDouble();
    }
  }

  void _presionarBotonCalculadora(dynamic n) {
    if (n is num) {
      setState(() {
        _valorActual = _valorActual * 10 + (n as num).toDouble();
        _pantallaCalculadora.text = "$_valorActual";
      });
      return;
    }

    switch (n) {
      case "+":
      case "-":
      case "*":
      case "/":
        if (_operacion == "") {
          _valorAnterior = _valorActual;
        } else {
          _valorAnterior = opera(_operacion);
        }

        _operacion = n;
        _valorActual = 0;

        setState(() {
          _pantallaAnterior.text = "$_valorAnterior $_operacion";
          _pantallaCalculadora.text = "0";
        });

        break;

      case "=":
        if (_operacion != "") {
          double resultado = opera(_operacion);

          setState(() {
            _pantallaCalculadora.text = "$resultado";
            _pantallaAnterior.text = "";
          });

          _valorActual = resultado;
          _valorAnterior = 0;
          _operacion = "";
        }

        break;
    }
  }

  Widget _construyeTeclado() {
    List<Widget> fila = [];

    for (int j = 0; j < simbolosBotones.length; j++) {
      List<Widget> columna = [];
      for (int i = 0; i < simbolosBotones[0].length; i++) {
        dynamic digito = simbolosBotones[j][i];
        columna.add(
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              MaterialButton(
                onPressed: () {
                  setState(() {
                    _presionarBotonCalculadora(digito);
                  });
                },
                color: Colors.black,
                child: Text("$digito", style: TextStyle(color: Colors.white)),
              ),
              SizedBox(height: 5),
            ],
          ),
        );
      }
      fila.add(
        Row(
          spacing: 10,
          mainAxisAlignment: MainAxisAlignment.center,
          children: columna,
        ),
      );
    }

    return Column(children: fila);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.titulo),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(height: 5),
              Container(
                height: 40,
                width: 350,
                color: Colors.grey,
                child: TextField(
                  controller: _pantallaAnterior,
                  textAlign: TextAlign.end,
                  style: TextStyle(fontSize: 20),
                ),
              ),
              SizedBox(height: 10),
              Container(
                height: 40,
                width: 350,
                color: Colors.grey,
                child: TextField(
                  controller: _pantallaCalculadora,
                  textAlign: TextAlign.end,
                  style: TextStyle(fontSize: 20),
                ),
              ),
              _construyeTeclado(),
            ],
          ),
        ),
      ),
    );
  }
}
