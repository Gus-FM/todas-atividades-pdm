# Atividades PDM

| Pasta | Atividade | Como executar |
|---|---|---|
| `atividadepdm01` | Estrutura do repositório `pdmII-261` (pasta `avaliacoes/avaliacao-01..10` com README) | — |
| `atividadepdm02` | Pilha em Dart | `dart run pilha.dart` |
| `atividadepdm03` | Agregação + JSON | `dart run agregacao.dart` |
| `atividadepdm04` | IoT de temperatura com sockets | `dart run servidor.dart` e, em outro terminal, `dart run cliente_iot.dart` |
| `atividadepdm06` | Layout responsivo animado (Flutter) | `flutter create --platforms=android .` e `flutter run` |
| `atividadepdm07` | Widget de tela inicial (Flutter + Android) | trocar `nomeAluno` em `lib/main.dart`, `flutter create --platforms=android .` e `flutter run` |
| `atividadepdm08` | App desktop Windows (cliente GitHub) | preencher `lib/github_oauth_credentials.dart`, `flutter create --platforms=windows .` e `flutter run -d windows` |
| `atividadepdm09` | Consumo de API REST + ListView (catálogo de produtos) | `flutter create --platforms=android .` e `flutter run` |

Os projetos Flutter contêm só o código-fonte (`lib/`, `pubspec.yaml`); o comando
`flutter create .` dentro da pasta gera as pastas de plataforma sem apagar os arquivos existentes.
