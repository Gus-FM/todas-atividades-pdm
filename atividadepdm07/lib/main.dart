import 'package:flutter/material.dart';
import 'package:home_widget/home_widget.dart';

import 'article_screen.dart';
import 'news_data.dart';

// >>> TROQUE PELO SEU NOME (exigido na atividade: nome do aluno no título) <<<
const String nomeAluno = 'SEU NOME AQUI';

// Nomes usados para comunicar com o widget nativo.
const String appGroupId = 'group.atividadepdm07'; // usado apenas no iOS
const String androidWidgetName = 'NewsWidget';
const String iOSWidgetName = 'NewsWidgets';

/// Salva a manchete e pede ao sistema para atualizar o widget da tela inicial.
void updateHeadline(NewsArticle newHeadline) {
  HomeWidget.saveWidgetData<String>('headline_title', newHeadline.title);
  HomeWidget.saveWidgetData<String>(
      'headline_description', newHeadline.description);
  HomeWidget.updateWidget(
    iOSName: iOSWidgetName,
    androidName: androidWidgetName,
  );
}

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  HomeWidget.setAppGroupId(appGroupId);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Notícias - $nomeAluno',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  void initState() {
    super.initState();
    // Coloca a primeira notícia no widget assim que o app abre.
    updateHeadline(articles.first);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Notícias - $nomeAluno'),
      ),
      body: ListView.separated(
        itemCount: articles.length,
        separatorBuilder: (_, __) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final article = articles[index];
          return ListTile(
            leading: const Icon(Icons.newspaper),
            title: Text(article.title),
            subtitle: Text(article.description),
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => ArticleScreen(article: article),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
