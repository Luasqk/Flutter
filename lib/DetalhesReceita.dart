import 'package:flutter/material.dart';

import 'FavoritosStore.dart';
import 'ImagemReceita.dart';
import 'Receita.dart';

class DetalhesReceita extends StatelessWidget {
  const DetalhesReceita({super.key, required this.receita});
  final Receita receita;

  @override
  Widget build(BuildContext context) {
    final r = receita;

    return Scaffold(
      appBar: AppBar(
        title: Text(r.nome, overflow: TextOverflow.ellipsis),
        actions: [
          ListenableBuilder(
            listenable: FavoritosStore.instancia,
            builder: (_, __) {
              final fav = FavoritosStore.instancia.contem(r.id);
              return IconButton(
                tooltip: fav ? 'Remover dos favoritos' : 'Adicionar aos favoritos',
                icon: Icon(fav ? Icons.favorite : Icons.favorite_border,
                    color: fav ? Colors.red : null),
                onPressed: () => FavoritosStore.instancia.alternar(r),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: ImagemReceita(
                  url: r.imagem, largura: 320, altura: 220, raio: 16),
            ),
            const SizedBox(height: 16),
            Text(r.nome,
                style:
                const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),

            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final t in r.tiposRefeicao) Chip(label: Text(t)),
                if (r.rating != null)
                  Chip(
                    avatar: const Icon(Icons.star, size: 18, color: Colors.amber),
                    label: Text(r.rating!.toStringAsFixed(1)),
                  ),
                if (r.porcoes != null && r.porcoes! > 0)
                  Chip(
                    avatar: const Icon(Icons.people, size: 18),
                    label: Text('${r.porcoes} porções'),
                  ),
              ],
            ),
            const SizedBox(height: 12),
            _linhaTempo('Preparo', r.prepMin),
            _linhaTempo('Cozimento', r.cookMin),
            _linhaTempo('Total', r.tempoTotal),

            const SizedBox(height: 24),
            const Text('Ingredientes',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            if (r.ingredientes.isEmpty)
              const Text('Ingredientes não informados.')
            else
              for (final ing in r.ingredientes)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 2),
                  child: Text('• $ing'),
                ),

            const SizedBox(height: 24),
            const Text('Modo de preparo',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            if (r.instrucoes.isEmpty)
              const Text('Instruções não informadas.')
            else
              for (var i = 0; i < r.instrucoes.length; i++)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Text('${i + 1}. ${r.instrucoes[i]}'),
                ),

            const SizedBox(height: 24),
            Center(
              child: OutlinedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Voltar'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _linhaTempo(String rotulo, int? minutos) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Text(
        '$rotulo: ${minutos != null ? '$minutos min' : 'não informado'}',
      ),
    );
  }
}