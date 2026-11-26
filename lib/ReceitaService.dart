import 'dart:convert';
import 'package:http/http.dart' as http;

import 'Receita.dart';

class ErroApi implements Exception {
  ErroApi(this.mensagem);
  final String mensagem;
  @override
  String toString() => mensagem;
}

class ReceitaService {
  static const _base= 'https://dummyjson.com/recipes';

  Future<List<Receita>> listar() => _buscar('$_base?limit=30');

  Future<List<Receita>> pesquisar(String termo) {
    final q = termo.trim();
    if (q.isEmpty) throw ErroApi('Digite o nome de uma receita.');
    return _buscar('$_base/search?q=${Uri.encodeQueryComponent(q)}');
  }

  Future<List<Receita>> _buscar(String url) async {
    try {
      final resposta =
      await http.get(Uri.parse(url)).timeout(const Duration(seconds: 10));

      if (resposta.statusCode != 200) {
        throw ErroApi(
            'O servidor respondeu com erro (${resposta.statusCode}). Tente novamente.');
      }

      final corpo = jsonDecode(resposta.body);
      if (corpo is! Map || corpo['recipes'] is! List) {
        throw ErroApi('O servidor enviou uma resposta inesperada.');
      }

      return (corpo['recipes'] as List)
          .map((e) => Receita.fromJson(e as Map<String, dynamic>))
          .toList();
    } on ErroApi {
      rethrow;
    } on FormatException {
      throw ErroApi('Os dados recebidos são inválidos.');
    } on TypeError {
      throw ErroApi('Os dados recebidos são incompatíveis.');
    } catch (_) {
      // SocketException, TimeoutException, etc.
      throw ErroApi('Falha de conexão. Verifique sua internet.');
    }
  }
}