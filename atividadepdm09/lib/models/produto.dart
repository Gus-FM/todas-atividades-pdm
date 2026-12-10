/// Modelo de domínio: um produto retornado pela API.
class Produto {
  const Produto({
    required this.id,
    required this.titulo,
    required this.descricao,
    required this.preco,
    required this.categoria,
    required this.avaliacao,
    required this.estoque,
    required this.miniatura,
    required this.imagens,
    this.marca,
  });

  final int id;
  final String titulo;
  final String descricao;
  final double preco;
  final String categoria;
  final double avaliacao;
  final int estoque;
  final String miniatura;
  final List<String> imagens;
  final String? marca;

  /// Converte um item do JSON da API em um objeto [Produto].
  factory Produto.fromJson(Map<String, dynamic> json) {
    return Produto(
      id: json['id'] as int,
      titulo: json['title'] as String? ?? 'Sem título',
      descricao: json['description'] as String? ?? '',
      preco: (json['price'] as num?)?.toDouble() ?? 0,
      categoria: json['category'] as String? ?? '',
      avaliacao: (json['rating'] as num?)?.toDouble() ?? 0,
      estoque: (json['stock'] as num?)?.toInt() ?? 0,
      miniatura: json['thumbnail'] as String? ?? '',
      imagens: (json['images'] as List<dynamic>? ?? const [])
          .whereType<String>()
          .toList(),
      marca: json['brand'] as String?,
    );
  }

  String get precoFormatado =>
      'US\$ ${preco.toStringAsFixed(2).replaceAll('.', ',')}';
}

/// Uma página de resultados da API (usada na paginação).
class PaginaProdutos {
  const PaginaProdutos({required this.produtos, required this.total});

  final List<Produto> produtos;
  final int total;

  factory PaginaProdutos.fromJson(Map<String, dynamic> json) {
    final lista = json['products'] as List<dynamic>;
    return PaginaProdutos(
      produtos: lista
          .map((item) => Produto.fromJson(item as Map<String, dynamic>))
          .toList(),
      total: (json['total'] as num).toInt(),
    );
  }
}
