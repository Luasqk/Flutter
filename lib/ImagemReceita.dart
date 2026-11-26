import 'package:flutter/material.dart';

class ImagemReceita extends StatelessWidget {
  const ImagemReceita({
    super.key,
    required this.url,
    this.largura = 56,
    this.altura = 56,
    this.raio = 8,
  });

  final String? url;
  final double largura;
  final double altura;
  final double raio;

  Widget _alternativa(BuildContext context) => Container(
    width: largura,
    height: altura,
    color: Theme.of(context).colorScheme.surfaceContainerHighest,
    child: const Icon(Icons.restaurant, color: Colors.grey),
  );

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(raio),
      child: (url == null)
          ? _alternativa(context)
          : Image.network(
        url!,
        width: largura,
        height: altura,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => _alternativa(context),
        loadingBuilder: (ctx, child, progresso) => progresso == null
            ? child
            : SizedBox(
          width: largura,
          height: altura,
          child: const Center(
              child: CircularProgressIndicator(strokeWidth: 2)),
        ),
      ),
    );
  }
}