import 'package:flutter/material.dart';

/// Imagem da internet com indicador de carregamento e ícone em caso de erro.
class ImagemRede extends StatelessWidget {
  const ImagemRede({super.key, required this.url, required this.tamanho});

  final String url;
  final double tamanho;

  @override
  Widget build(BuildContext context) {
    final fundo = Theme.of(context).colorScheme.surfaceContainerHighest;
    final placeholder = Container(
      width: tamanho,
      height: tamanho,
      color: fundo,
      alignment: Alignment.center,
      child: const Icon(Icons.image_not_supported_outlined),
    );

    if (url.isEmpty) return placeholder;

    return Image.network(
      url,
      width: tamanho,
      height: tamanho,
      fit: BoxFit.cover,
      // Decodifica em tamanho reduzido para economizar memória em listas longas.
      cacheWidth: (tamanho * MediaQuery.devicePixelRatioOf(context)).round(),
      loadingBuilder: (context, child, progresso) {
        if (progresso == null) return child;
        return Container(
          width: tamanho,
          height: tamanho,
          color: fundo,
          alignment: Alignment.center,
          child: const SizedBox(
            width: 20,
            height: 20,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
        );
      },
      errorBuilder: (context, error, stackTrace) => placeholder,
    );
  }
}
