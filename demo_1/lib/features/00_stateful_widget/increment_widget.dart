import 'package:flutter/material.dart';

class IncrementWidget extends StatefulWidget {
  const IncrementWidget({super.key});

  // 1. Crea el estado
  @override
  State<IncrementWidget> createState() => _IncrementWidgetState();
}

class _IncrementWidgetState extends State<IncrementWidget> {
  int _counter = 0;

  // 2. Inicializa el estado
  @override
  void initState() {
    super.initState();
    _counter = 0;
  }

  void _incrementCounter() {
    _counter++;
    //4. Cambia el estado y vuelve a Renderizar.
    setState(() {});
  }

  String _veces() {
    if (_counter == 1) {
      return "vez";
    }
    return "veces";
  }

  @override
  Widget build(BuildContext context) {
    //3. Renderiza el contenido visual
    return Padding(
      padding: const EdgeInsets.all(14.0),
      child: Container(
        color: Colors.lightBlue,
        width: double.infinity,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          //El parámetro children es común para alojar varios widgets
          children: <Widget>[
            const Text('El botón ha sido pulsado'),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            Text(_veces()),
            SizedBox(height: 20.0),
            ElevatedButton(
              onPressed: _incrementCounter,
              child: const Icon(Icons.add, size: 24.0),
            ),
          ],
        ),
      ),
    );
  }
}
