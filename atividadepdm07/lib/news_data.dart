class NewsArticle {
  const NewsArticle({
    required this.title,
    required this.description,
    required this.articleText,
  });

  final String title;
  final String description;
  final String articleText;
}

const String _lorem =
    'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod '
    'tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim '
    'veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea '
    'commodo consequat.';

const List<NewsArticle> articles = [
  NewsArticle(
    title: 'Flutter lança nova versão estável',
    description: 'Melhorias de desempenho e novos widgets Material 3.',
    articleText: _lorem,
  ),
  NewsArticle(
    title: 'Widgets na tela inicial',
    description: 'Como levar informações do app para a tela inicial do celular.',
    articleText: _lorem,
  ),
  NewsArticle(
    title: 'Dart 3 e pattern matching',
    description: 'Records, patterns e sealed classes deixam o código mais seguro.',
    articleText: _lorem,
  ),
  NewsArticle(
    title: 'Desenvolvimento multiplataforma',
    description: 'Um único código para Android, iOS, web e desktop.',
    articleText: _lorem,
  ),
];
