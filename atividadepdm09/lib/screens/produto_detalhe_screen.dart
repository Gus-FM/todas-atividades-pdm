import 'package:flutter/material.dart';

import '../models/produto.dart';
import '../widgets/imagem_rede.dart';

class ProdutoDetalheScreen extends StatelessWidget {
  const ProdutoDetalheScreen({super.key, required this.produto});

  final Produto produto;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final largura = MediaQuery.sizeOf(context).width;

    return Scaffold(
      appBar: AppBar(title: Text(produto.titulo)),
      body: ListView(
        children: [
          Hero(
            tag: 'produto-${produto.id}',
            child: ImagemRede(
              url: produto.imagens.isNotEmpty
                  ? produto.imagens.first
                  : produto.miniatura,
              tamanho: largura,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(produto.titulo, style: tema.textTheme.headlineSmall),
                if (produto.marca != null)
                  Text(produto.marca!,
                      style: tema.textTheme.titleSmall
                          ?.copyWith(color: tema.colorScheme.onSurfaceVariant)),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Text(
                      produto.precoFormatado,
                      style: tema.textTheme.headlineMedium?.copyWith(
                        color: tema.colorScheme.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Spacer(),
                    const Icon(Icons.star, color: Colors.amber),
                    Text(produto.avaliacao.toStringAsFixed(1),
                        style: tema.textTheme.titleMedium),
                  ],
                ),
                const SizedBox(height: 16),
                Text(produto.descricao, style: tema.textTheme.bodyLarge),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 8,
                  children: [
                    Chip(
                      avatar: const Icon(Icons.category, size: 18),
                      label: Text(produto.categoria),
                    ),
                    Chip(
                      avatar: const Icon(Icons.inventory_2, size: 18),
                      label: Text('${produto.estoque} em estoque'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
