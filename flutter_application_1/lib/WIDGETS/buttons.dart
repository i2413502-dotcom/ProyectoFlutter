import 'package:flutter/material.dart';

class BtnLigt extends StatelessWidget {
  final String numero;
  final void Function(String) onClick;

  const BtnLigt({
    super.key,
    required this.numero,
    required this.onClick,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        debugPrint("Click $numero");
        onClick(numero);
      },
      style: ButtonStyle(
        backgroundColor: MaterialStateProperty.all(
          const Color.fromARGB(255, 13, 110, 110),
        ),
      ),
      child: Text(
        numero,
        style: const TextStyle(
          fontSize: 24,
          color: Color.fromARGB(255, 248, 247, 247),
        ),
      ),
    );
  }
}

class BtnDark extends StatelessWidget {
  final String simbolo;
  final void Function(String) onClick;

  const BtnDark({
    super.key,
    required this.simbolo,
    required this.onClick,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        debugPrint("Click $simbolo");
        onClick(simbolo);
      },
      style: ButtonStyle(
        backgroundColor: MaterialStateProperty.all(
          const Color.fromARGB(255, 38, 146, 146),
        ),
      ),
      child: Text(
        simbolo,
        style: const TextStyle(
          fontSize: 24,
          color: Color.fromARGB(244, 227, 238, 225),
        ),
      ),
    );
  }
}
