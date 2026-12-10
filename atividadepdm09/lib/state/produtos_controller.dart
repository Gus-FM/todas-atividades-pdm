import 'dart:collection';

import 'package:flutter/foundation.dart';

import '../models/produto.dart';
import '../services/produto_service.dart';

/// Gerenciamento de estado com ChangeNotifier: a tela escuta este objeto
/// e é reconstruída sempre que os dados chegam ou o estado muda.
class ProdutosController extends ChangeNotifier {
  ProdutosController({ProdutoService? service})
      : _service = service ?? ProdutoService();

  static const int tamanhoPagina = 20;

  final ProdutoService _service;

  final List<Produto> _produtos = [];

  /// Visão somente-leitura da lista (sem copiar os itens a cada acesso).
  late final UnmodifiableListView<Produto> produtos =
      UnmodifiableListView(_produtos);

  bool carregando = false; // primeira carga / recarga
  bool carregandoMais = false; // próxima página
  String? erro; // erro da última carga / recarga
  String? erroPaginacao; // erro ao buscar mais itens
  int _total = 0;
  bool _descartado = false;

  bool get temMais => _produtos.length < _total;

  /// Só avisa a tela se ela ainda existir (evita erro se o usuário sair
  /// da tela enquanto a requisição ainda está em andamento).
  void _avisar() {
    if (!_descartado) notifyListeners();
  }

  /// Carrega (ou recarrega) a primeira página.
  Future<void> carregar() async {
    if (carregando) return;
    carregando = true;
    erro = null;
    erroPaginacao = null;
    _avisar();
    try {
      final pagina = await _service.buscarProdutos(limite: tamanhoPagina);
      _produtos
        ..clear()
        ..addAll(pagina.produtos);
      _total = pagina.total;
    } on ApiException catch (e) {
      erro = e.mensagem;
    } catch (_) {
      erro = 'Ocorreu um erro inesperado.';
    } finally {
      carregando = false;
      _avisar();
    }
  }

  /// Busca a próxima página (rolagem infinita).
  Future<void> carregarMais() async {
    if (carregando || carregandoMais || !temMais) return;
    carregandoMais = true;
    erroPaginacao = null;
    _avisar();
    try {
      final pagina = await _service.buscarProdutos(
        limite: tamanhoPagina,
        pular: _produtos.length,
      );
      _produtos.addAll(pagina.produtos);
      _total = pagina.total;
    } on ApiException catch (e) {
      erroPaginacao = e.mensagem;
    } catch (_) {
      erroPaginacao = 'Erro ao carregar mais produtos.';
    } finally {
      carregandoMais = false;
      _avisar();
    }
  }

  @override
  void dispose() {
    _descartado = true;
    super.dispose();
  }
}
