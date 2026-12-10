import 'package:flutter/material.dart';

import '../models/produto.dart';
import 'imagem_rede.dart';

/// Card personalizado de cada item da ListView: imagem, nome, descrição e preço.
class ProdutoCard extends StatelessWidget {
  const ProdutoCard({super.key, required this.produto, required this.onTap});

  final Produto produto;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final cores = tema.colorScheme;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      clipBehavior: Clip.antiAlias,
      elevation: 1,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Hero(
                tag: 'produto-${produto.id}',
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: ImagemRede(url: produto.miniatura, tamanho: 92),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      produto.titulo,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: tema.textTheme.titleMedium
                          ?.copyWith(fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      produto.descricao,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: tema.textTheme.bodySmall
                          ?.copyWith(color: cores.onSurfaceVariant),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Text(
                          produto.precoFormatado,
                          style: tema.textTheme.titleSmall?.copyWith(
                            color: cores.primary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const Spacer(),
                        const Icon(Icons.star, size: 16, color: Colors.amber),
                        const SizedBox(width: 2),
                        Text(produto.avaliacao.toStringAsFixed(1),
                            style: tema.textTheme.labelMedium),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Chip(
                      label: Text(produto.categoria),
                      visualDensity: VisualDensity.compact,
                      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      labelStyle: tema.textTheme.labelSmall,
                      padding: EdgeInsets.zero,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
