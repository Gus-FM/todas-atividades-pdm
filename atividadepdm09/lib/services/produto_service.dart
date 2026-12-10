import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

import '../models/produto.dart';

/// Erro com mensagem amigável para exibir na tela.
class ApiException implements Exception {
  const ApiException(this.mensagem);
  final String mensagem;

  @override
  String toString() => mensagem;
}

/// Responsável por fazer a requisição HTTP GET e decodificar o JSON.
class ProdutoService {
  ProdutoService({http.Client? client}) : _client = client ?? http.Client();

  static const String _baseUrl = 'https://dummyjson.com/products';
  static const Duration _timeout = Duration(seconds: 10);

  final http.Client _client;

  Future<PaginaProdutos> buscarProdutos({int limite = 20, int pular = 0}) async {
    final url = Uri.parse(_baseUrl).replace(queryParameters: {
      'limit': '$limite',
      'skip': '$pular',
    });

    // 1) Requisição com tratamento de timeout e falta de internet
    final http.Response resposta;
    try {
      resposta = await _client.get(url).timeout(_timeout);
    } on TimeoutException {
      throw const ApiException(
          'O servidor demorou para responder. Tente novamente.');
    } on SocketException {
      throw const ApiException(
          'Sem conexão com a internet. Verifique sua rede e tente de novo.');
    } on http.ClientException {
      throw const ApiException('Não foi possível falar com o servidor.');
    }

    // 2) Tratamento de status HTTP
    if (resposta.statusCode != 200) {
      throw ApiException(
          'O servidor respondeu com erro (código ${resposta.statusCode}).');
    }

    // 3) Decodificação do JSON e conversão para objetos do modelo
    try {
      final json =
          jsonDecode(utf8.decode(resposta.bodyBytes)) as Map<String, dynamic>;
      return PaginaProdutos.fromJson(json);
    } on FormatException {
      throw const ApiException('Resposta inválida recebida do servidor.');
    } on TypeError {
      throw const ApiException('Os dados recebidos estão em formato inesperado.');
    }
  }
}
