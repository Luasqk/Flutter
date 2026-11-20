import 'package:flutter/material.dart';
import 'Guia.dart';

class Aula4 extends StatelessWidget {
  const Aula4({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Guia(),
    );
  }
}
