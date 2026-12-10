import 'package:flutter/material.dart';

import 'main.dart';
import 'news_data.dart';

class ArticleScreen extends StatelessWidget {
  const ArticleScreen({super.key, required this.article});

  final NewsArticle article;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(article.title)),
      floatingActionButton: FloatingActionButton.extended(
        icon: const Icon(Icons.widgets),
        label: const Text('Enviar para o widget'),
        onPressed: () {
          updateHeadline(article);
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Widget da tela inicial atualizado')),
          );
        },
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(article.description,
              style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 16),
          Text(article.articleText),
        ],
      ),
    );
  }
}
