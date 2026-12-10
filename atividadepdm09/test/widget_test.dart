import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

import 'package:atividadepdm09/models/produto.dart';
import 'package:atividadepdm09/services/produto_service.dart';
import 'package:atividadepdm09/state/produtos_controller.dart';

/// Testes sem internet: usam um cliente HTTP falso (MockClient).
void main() {
  final jsonPagina = {
    'products': [
      {
        'id': 1,
        'title': 'Celular',
        'description': 'Um celular',
        'price': 199.9,
        'category': 'smartphones',
        'rating': 4.5,
        'stock': 10,
        'thumbnail': 'https://exemplo.com/1.jpg',
        'images': ['https://exemplo.com/1a.jpg'],
      },
    ],
    'total': 1,
  };

  test('converte o JSON em objetos Produto', () {
    final pagina = PaginaProdutos.fromJson(jsonPagina);
    expect(pagina.total, 1);
    expect(pagina.produtos.single.titulo, 'Celular');
    expect(pagina.produtos.single.preco, 199.9);
    expect(pagina.produtos.single.marca, isNull);
  });

  test('controller carrega os produtos da API', () async {
    final client = MockClient(
        (_) async => http.Response(jsonEncode(jsonPagina), 200));
    final controller =
        ProdutosController(service: ProdutoService(client: client));

    await controller.carregar();

    expect(controller.erro, isNull);
    expect(controller.produtos, hasLength(1));
    expect(controller.temMais, isFalse);
  });

  test('controller mostra mensagem amigável quando o servidor falha', () async {
    final client = MockClient((_) async => http.Response('erro', 500));
    final controller =
        ProdutosController(service: ProdutoService(client: client));

    await controller.carregar();

    expect(controller.produtos, isEmpty);
    expect(controller.erro, contains('500'));
  });

  test('controller trata JSON inválido', () async {
    final client = MockClient((_) async => http.Response('isto não é json', 200));
    final controller =
        ProdutosController(service: ProdutoService(client: client));

    await controller.carregar();

    expect(controller.erro, 'Resposta inválida recebida do servidor.');
  });
}
