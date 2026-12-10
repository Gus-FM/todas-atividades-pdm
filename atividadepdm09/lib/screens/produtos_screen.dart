import 'package:flutter/material.dart';

import '../state/produtos_controller.dart';
import '../widgets/estado_erro.dart';
import '../widgets/produto_card.dart';
import 'produto_detalhe_screen.dart';

class ProdutosScreen extends StatefulWidget {
  const ProdutosScreen({super.key});

  @override
  State<ProdutosScreen> createState() => _ProdutosScreenState();
}

class _ProdutosScreenState extends State<ProdutosScreen> {
  final ProdutosController _controller = ProdutosController();
  final ScrollController _scroll = ScrollController();

  @override
  void initState() {
    super.initState();
    _controller.carregar();
    _scroll.addListener(_aoRolar);
    _controller.addListener(_aoMudarEstado);
  }

  void _aoRolar() {
    // Perto do fim da lista: busca a próxima página.
    if (_scroll.position.pixels >= _scroll.position.maxScrollExtent - 300) {
      _controller.carregarMais();
    }
  }

  /// Em telas grandes (tablet, desktop) a primeira página pode caber inteira
  /// na tela, e aí não existe rolagem para disparar a próxima página.
  /// Depois de desenhar, se a lista ainda não rola, busca mais itens.
  void _aoMudarEstado() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_scroll.hasClients) return;
      if (_scroll.position.maxScrollExtent <= 0) {
        _controller.carregarMais();
      }
    });
  }

  /// Recarrega a lista. Se falhar mas já houver itens na tela,
  /// avisa o usuário com uma SnackBar (a lista antiga continua visível).
  Future<void> _recarregar() async {
    await _controller.carregar();
    if (!mounted) return;
    final erro = _controller.erro;
    if (erro != null && _controller.produtos.isNotEmpty) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(
          content: Text(erro),
          action: SnackBarAction(label: 'Tentar novamente', onPressed: _recarregar),
        ));
    }
  }

  @override
  void dispose() {
    _controller.removeListener(_aoMudarEstado);
    _scroll.dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Catálogo de Produtos'),
        actions: [
          ListenableBuilder(
            listenable: _controller,
            builder: (context, _) => IconButton(
              tooltip: 'Recarregar',
              icon: const Icon(Icons.refresh),
              onPressed: _controller.carregando ? null : _recarregar,
            ),
          ),
        ],
      ),
      // A interface reage automaticamente às mudanças do controller.
      body: ListenableBuilder(
        listenable: _controller,
        builder: (context, _) => _buildCorpo(context),
      ),
    );
  }

  Widget _buildCorpo(BuildContext context) {
    final c = _controller;

    // Indicador de progresso enquanto aguarda a primeira resposta
    if (c.carregando && c.produtos.isEmpty) {
      return const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 16),
            Text('Carregando produtos...'),
          ],
        ),
      );
    }

    // Mensagem amigável em caso de falha
    if (c.erro != null && c.produtos.isEmpty) {
      return EstadoErro(mensagem: c.erro!, aoTentarNovamente: c.carregar);
    }

    if (c.produtos.isEmpty) {
      return EstadoErro(
        mensagem: 'Nenhum produto encontrado.',
        icone: Icons.inventory_2_outlined,
        aoTentarNovamente: c.carregar,
      );
    }

    final produtos = c.produtos;

    // Pull-to-refresh + ListView.builder (cria itens sob demanda)
    return RefreshIndicator(
      onRefresh: _recarregar,
      child: ListView.builder(
        controller: _scroll,
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(12, 12, 12, 24),
        itemCount: produtos.length + 1, // +1 = rodapé
        itemBuilder: (context, index) {
          if (index == produtos.length) return _buildRodape(c);
          final produto = produtos[index];
          return ProdutoCard(
            produto: produto,
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => ProdutoDetalheScreen(produto: produto),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildRodape(ProdutosController c) {
    if (c.carregandoMais) {
      return const Padding(
        padding: EdgeInsets.all(16),
        child: Center(child: CircularProgressIndicator()),
      );
    }
    if (c.erroPaginacao != null) {
      return Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(c.erroPaginacao!, textAlign: TextAlign.center),
            TextButton(
              onPressed: c.carregarMais,
              child: const Text('Tentar novamente'),
            ),
          ],
        ),
      );
    }
    if (!c.temMais) {
      return Padding(
        padding: const EdgeInsets.all(16),
        child: Center(
          child: Text('${c.produtos.length} produtos carregados'),
        ),
      );
    }
    return const SizedBox(height: 48);
  }
}
