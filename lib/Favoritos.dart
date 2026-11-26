import 'package:flutter/material.dart';
import 'DetalhesReceita.dart';
import 'FavoritosStore.dart';
import 'ImagemReceita.dart';

class Favoritos extends StatelessWidget {
  const Favoritos({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Favoritos')),
      body: ListenableBuilder(
        listenable: FavoritosStore.instancia,
        builder: (context, _) {
          final itens = FavoritosStore.instancia.itens;

          if (itens.isEmpty) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.favorite_border, size: 64, color: Colors.grey),
                    SizedBox(height: 12),
                    Text('Você ainda não favoritou nenhuma receita.',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 18)),
                    SizedBox(height: 8),
                    Text('Toque no coração de uma receita para salvá-la aqui.',
                        textAlign: TextAlign.center),
                  ],
                ),
              ),
            );
          }

          return ListView.separated(
            itemCount: itens.length,
            separatorBuilder: (_, __) => const Divider(height: 1),
            itemBuilder: (_, i) {
              final r = itens[i];
              return ListTile(
                leading: ImagemReceita(url: r.imagem),
                title: Text(r.nome, maxLines: 2, overflow: TextOverflow.ellipsis),
                subtitle: r.tiposRefeicao.isEmpty
                    ? null
                    : Text(r.tiposRefeicao.join(' · ')),
                trailing: IconButton(
                  tooltip: 'Remover dos favoritos',
                  icon: const Icon(Icons.favorite, color: Colors.red),
                  onPressed: () => FavoritosStore.instancia.remover(r.id),
                ),
                onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => DetalhesReceita(receita: r))),
              );
            },
          );
        },
      ),
    );
  }
}