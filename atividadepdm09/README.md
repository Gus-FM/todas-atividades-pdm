# Atividade-09 — Consumo de API e ListView dinâmica

App Flutter que busca produtos na API REST pública `https://dummyjson.com/products`
(HTTP GET com o pacote `http`) e mostra os itens em um `ListView.builder` com cards.

## Etapas do problema → onde estão no código

| Etapa | Arquivo |
|---|---|
| Requisição HTTP GET (pacote `http`) | `lib/services/produto_service.dart` |
| Tratamento de erros (timeout, sem internet, status inválido, JSON inválido) | `lib/services/produto_service.dart` |
| Decodificar JSON e converter em objetos (`Produto.fromJson`) | `lib/models/produto.dart` |
| Gerenciamento de estado (`ChangeNotifier` + `ListenableBuilder`) | `lib/state/produtos_controller.dart` |
| `ListView.builder` com cards personalizados (imagem, nome, descrição, preço) | `lib/screens/produtos_screen.dart`, `lib/widgets/produto_card.dart` |

## Desafios

- **Indicador de progresso:** `CircularProgressIndicator` na primeira carga e no fim da lista.
- **Mensagens amigáveis de erro:** tela com ícone, texto e botão "Tentar novamente".
- **Grandes volumes de dados:** paginação de 20 em 20 itens com rolagem infinita; o `ListView.builder` cria só os itens visíveis e as imagens são decodificadas em tamanho reduzido (`cacheWidth`).
- **Pull-to-refresh:** `RefreshIndicator` (arraste a lista para baixo).

## Como executar

```
flutter create --platforms=android .
flutter pub get
flutter run
```

## Testes automatizados

`test/widget_test.dart` testa a conversão do JSON e o tratamento de erros
(servidor com erro e JSON inválido) usando um cliente HTTP falso, sem internet:

```
flutter test
```

## Evidências

Coloque nesta pasta os prints das telas durante a execução: carregamento, lista,
detalhe do produto e erro (ex.: com o modo avião ligado).
