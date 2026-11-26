import 'package:flutter/foundation.dart';
import 'Receita.dart';

class FavoritosStore extends ChangeNotifier {
  FavoritosStore._();
  static final FavoritosStore instancia = FavoritosStore._();

  final Map<int, Receita> _itens = {}; // chave = id → sem duplicatas

  List<Receita> get itens => _itens.values.toList();
  bool contem(int id) => _itens.containsKey(id);

  void alternar(Receita r) {
    if (_itens.containsKey(r.id)) {
      _itens.remove(r.id);
    } else {
      _itens[r.id] = r;
    }
    notifyListeners();
  }

  void remover(int id) {
    if (_itens.remove(id) != null) notifyListeners();
  }
}