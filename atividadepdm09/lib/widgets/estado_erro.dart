import 'package:flutter/material.dart';

/// Tela amigável para erro ou lista vazia, com botão de tentar novamente.
/// Fica dentro de um ListView para que o pull-to-refresh também funcione.
class EstadoErro extends StatelessWidget {
  const EstadoErro({
    super.key,
    required this.mensagem,
    required this.aoTentarNovamente,
    this.icone = Icons.cloud_off,
  });

  final String mensagem;
  final Future<void> Function() aoTentarNovamente;
  final IconData icone;

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: aoTentarNovamente,
      child: LayoutBuilder(
        builder: (context, constraints) => ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          children: [
            ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(icone, size: 72, color: Colors.grey),
                    const SizedBox(height: 16),
                    Text(
                      mensagem,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 16),
                    FilledButton.icon(
                      onPressed: aoTentarNovamente,
                      icon: const Icon(Icons.refresh),
                      label: const Text('Tentar novamente'),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
