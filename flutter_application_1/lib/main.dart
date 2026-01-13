import 'package:flutter/material.dart';
import 'package:flutter_application_1/WIDGETS/buttons.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CASTRO CALCULADORA',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'CALCULADORA'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final TextEditingController _ctrlDisplay = TextEditingController();

  double aux1 = 0;
  double aux2 = 0;
  String operacion = "";

  void setAux1(String sim) {
    setState(() {
      operacion = sim;
      aux1 = double.tryParse(_ctrlDisplay.text) ?? 0;
      _ctrlDisplay.clear();
    });
  }

  void setAux2() {
    aux2 = double.tryParse(_ctrlDisplay.text) ?? 0;
  }

  void calcular() {
    double resultado = 0;

    switch (operacion) {
      case "+":
        resultado = aux1 + aux2;
        break;
      case "-":
        resultado = aux1 - aux2;
        break;
      case "x":
        resultado = aux1 * aux2;
        break;
      case "/":
        resultado = aux2 != 0 ? aux1 / aux2 : 0;
        break;
    }

    setState(() {
      _ctrlDisplay.text = resultado.toString();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: _ctrlDisplay,
              textAlign: TextAlign.right,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                BtnLigt(numero: "7", onClick: (n) => _ctrlDisplay.text += n),
                BtnLigt(numero: "8", onClick: (n) => _ctrlDisplay.text += n),
                BtnLigt(numero: "9", onClick: (n) => _ctrlDisplay.text += n),
                ElevatedButton(onPressed: () => setAux1("/"), child: const Text("/")),
              
                
              ],
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                BtnLigt(numero: "4", onClick: (n) => _ctrlDisplay.text += n),
                BtnLigt(numero: "5", onClick: (n) => _ctrlDisplay.text += n),
                BtnLigt(numero: "6", onClick: (n) => _ctrlDisplay.text += n),
                ElevatedButton(onPressed: () => setAux1("x"), child: const Text("x")),
                
                
              ],
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                BtnLigt(numero: "1", onClick: (n) => _ctrlDisplay.text += n),
                BtnLigt(numero: "2", onClick: (n) => _ctrlDisplay.text += n),
                BtnLigt(numero: "3", onClick: (n) => _ctrlDisplay.text += n),
                ElevatedButton(onPressed: () => setAux1("-"), child: const Text("-")),
              ],
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                BtnLigt(numero: "0", onClick: (n) => _ctrlDisplay.text += n),
                BtnLigt(numero: ".", onClick: (n) => _ctrlDisplay.text += n),
                ElevatedButton(onPressed: () => setAux1("+"), child: const Text("+")),
                ElevatedButton(onPressed: () {
                  setAux2();
                  calcular();
                }, child: const Text("=")),

              ],
            ),
          ],
        ),
      ),
    );
  }
}
