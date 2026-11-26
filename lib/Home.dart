import 'package:flutter/material.dart';
import 'Favoritos.dart';
import 'Listagem.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Icon(Icons.restaurant_menu,
                  size: 96, color: Theme.of(context).colorScheme.primary),
              const SizedBox(height: 16),
              const Text('Saborê',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              const Text('Descubra, pesquise e salve suas receitas favoritas.',
                  textAlign: TextAlign.center, style: TextStyle(fontSize: 16)),
              const SizedBox(height: 40),
              FilledButton.icon(
                icon: const Icon(Icons.list),
                label: const Text('Ver receitas'),
                onPressed: () => Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const Listagem())),
              ),
              const SizedBox(height: 12),
              FilledButton.tonalIcon(
                icon: const Icon(Icons.search),
                label: const Text('Pesquisar receita'),
                onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const Listagem(focarPesquisa: true))),
              ),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                icon: const Icon(Icons.favorite_border),
                label: const Text('Favoritos'),
                onPressed: () => Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const Favoritos())),
              ),
            ],
          ),
        ),
      ),
    );
  }
}