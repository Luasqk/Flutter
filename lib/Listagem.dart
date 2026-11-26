import 'package:flutter/material.dart';
import 'DetalhesReceita.dart';
import 'Favoritos.dart';
import 'FavoritosStore.dart';
import 'ImagemReceita.dart';
import 'Receita.dart';
import 'ReceitaService.dart';

enum Estado { carregando, sucesso, vazio, erro }

class Listagem extends StatefulWidget {
  const Listagem({super.key, this.focarPesquisa = false});
  final bool focarPesquisa;

  @override
  State<Listagem> createState() => _ListagemState();
}

class _ListagemState extends State<Listagem> {
  final _service = ReceitaService();
  final _controller = TextEditingController();

  Estado _estado = Estado.carregando;
  List<Receita> _receitas = [];
  String? _erroCampo; // erro de validação do campo (consulta vazia)
  String _mensagemErro = ''; // erro de rede
  String _termoAtivo = ''; // termo da última consulta
  int _ultimaBusca = 0; // identifica consultas concorrentes

  @override
  void initState() {
    super.initState();
    _carregar();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _carregar({String? termo}) async {
    final id = ++_ultimaBusca;
    setState(() => _estado = Estado.carregando);

    try {
      final resultado = termo == null
          ? await _service.listar()
          : await _service.pesquisar(termo);

      if (!mounted || id != _ultimaBusca) return;
      setState(() {
        _receitas = resultado;
        _termoAtivo = termo ?? '';
        _estado = resultado.isEmpty ? Estado.vazio : Estado.sucesso;
      });
    } on ErroApi catch (e) {
      if (!mounted || id != _ultimaBusca) return;
      setState(() {
        _mensagemErro = e.mensagem;
        _termoAtivo = termo ?? '';
        _estado = Estado.erro;
      });
    }
  }

  void _pesquisar() {
    final termo = _controller.text.trim();
    if (termo.isEmpty) {
      setState(() => _erroCampo = 'Digite o nome de uma receita.');
      return;
    }
    setState(() => _erroCampo = null);
    FocusScope.of(context).unfocus();
    _carregar(termo: termo);
  }

  void _limpar() {
    _controller.clear();
    setState(() => _erroCampo = null);
    _carregar();
  }

  void _tentarNovamente() =>
      _carregar(termo: _termoAtivo.isEmpty ? null : _termoAtivo);

  @override
  Widget build(BuildContext context) {
    final ocupado = _estado == Estado.carregando;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Receitas'),
        actions: [
          IconButton(
            tooltip: 'Favoritos',
            icon: const Icon(Icons.favorite),
            onPressed: () => Navigator.push(context,
                MaterialPageRoute(builder: (_) => const Favoritos())),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    autofocus: widget.focarPesquisa,
                    textInputAction: TextInputAction.search,
                    onSubmitted: (_) => ocupado ? null : _pesquisar(),
                    onChanged: (_) {
                      if (_erroCampo != null) setState(() => _erroCampo = null);
                    },
                    decoration: InputDecoration(
                      labelText: 'Digite o nome da receita',
                      errorText: _erroCampo,
                      border: const OutlineInputBorder(),
                      suffixIcon: IconButton(
                        tooltip: 'Limpar pesquisa',
                        icon: const Icon(Icons.clear),
                        onPressed: ocupado ? null : _limpar,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: FilledButton(
                    onPressed: ocupado ? null : _pesquisar,
                    child: const Text('Pesquisar'),
                  ),
                ),
              ],
            ),
          ),
          if (_termoAtivo.isNotEmpty && !ocupado)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Align(
                alignment: Alignment.centerLeft,
                child: TextButton.icon(
                  icon: const Icon(Icons.arrow_back),
                  label: Text('Resultados para "$_termoAtivo" · voltar à listagem'),
                  onPressed: _limpar,
                ),
              ),
            ),
          Expanded(child: _corpo()),
        ],
      ),
    );
  }

  Widget _corpo() {
    switch (_estado) {
      case Estado.carregando:
        return const Center(child: CircularProgressIndicator());

      case Estado.erro:
        return _Mensagem(
          icone: Icons.wifi_off,
          titulo: 'Não foi possível carregar',
          texto: _mensagemErro,
          rotuloAcao: 'Tentar novamente',
          onAcao: _tentarNovamente,
        );

      case Estado.vazio:
        return _Mensagem(
          icone: Icons.search_off,
          titulo: 'Nenhuma receita encontrada',
          texto: 'Não achamos resultados para "$_termoAtivo".',
          rotuloAcao: 'Voltar à listagem',
          onAcao: _limpar,
        );

      case Estado.sucesso:
        return ListView.separated(
          itemCount: _receitas.length,
          separatorBuilder: (_, __) => const Divider(height: 1),
          itemBuilder: (context, i) {
            final r = _receitas[i];
            return ListTile(
              leading: ImagemReceita(url: r.imagem),
              title: Text(r.nome, maxLines: 2, overflow: TextOverflow.ellipsis),
              subtitle: r.tiposRefeicao.isEmpty
                  ? null
                  : Text(r.tiposRefeicao.join(' · ')),
              trailing: ListenableBuilder(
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
              // push preserva esta tela (busca e rolagem) ao voltar com pop
              onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => DetalhesReceita(receita: r))),
            );
          },
        );
    }
  }
}

class _Mensagem extends StatelessWidget {
  const _Mensagem({
    required this.icone,
    required this.titulo,
    required this.texto,
    this.rotuloAcao,
    this.onAcao,
  });

  final IconData icone;
  final String titulo;
  final String texto;
  final String? rotuloAcao;
  final VoidCallback? onAcao;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icone, size: 64, color: Colors.grey),
            const SizedBox(height: 12),
            Text(titulo,
                textAlign: TextAlign.center,
                style:
                const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(texto, textAlign: TextAlign.center),
            if (rotuloAcao != null) ...[
              const SizedBox(height: 16),
              FilledButton(onPressed: onAcao, child: Text(rotuloAcao!)),
            ],
          ],
        ),
      ),
    );
  }
}