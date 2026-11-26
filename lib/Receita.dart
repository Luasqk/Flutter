class Receita {
  const Receita({
    required this.id,
    required this.nome,
    required this.ingredientes,
    required this.instrucoes,
    required this.tiposRefeicao,
    this.imagem,
    this.prepMin,
    this.cookMin,
    this.porcoes,
    this.rating,
  });

  final int id;
  final String nome;
  final List<String> ingredientes;
  final List<String> instrucoes;
  final List<String> tiposRefeicao;
  final String? imagem;
  final int? prepMin;
  final int? cookMin;
  final int? porcoes;
  final num? rating;


  int? get tempoTotal =>
      (prepMin != null && cookMin != null) ? prepMin! + cookMin! : null;

  factory Receita.fromJson(Map<String, dynamic> j) {
    List<String> lista(dynamic v) =>
        v is List ? v.map((e) => e.toString()).toList() : <String>[];

    int? inteiro(dynamic v) => v is num ? v.toInt() : null;

    final nomeBruto = j['name'];
    final nome = (nomeBruto is String && nomeBruto.trim().isNotEmpty)
        ? nomeBruto.trim()
        : 'Receita sem nome';

    final img = j['image'];

    return Receita(
      id: j['id'] as int,
      nome: nome,
      ingredientes: lista(j['ingredients']),
      instrucoes: lista(j['instructions']),
      tiposRefeicao: lista(j['mealType']),
      imagem: (img is String && img.isNotEmpty) ? img : null,
      prepMin: inteiro(j['prepTimeMinutes']),
      cookMin: inteiro(j['cookTimeMinutes']),
      porcoes: inteiro(j['servings']),
      rating: j['rating'] is num ? j['rating'] as num : null,
    );
  }
}