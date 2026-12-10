import 'models.dart';

final User user_0 = User(
  name: const Name(first: 'Eu', last: 'Mesmo'),
  avatarColor: 0xFF6750A4,
  lastActive: DateTime.now(),
);
final User user_1 = User(
  name: const Name(first: 'Ana', last: 'Ribeiro'),
  avatarColor: 0xFF00897B,
  lastActive: DateTime.now().subtract(const Duration(minutes: 10)),
);
final User user_2 = User(
  name: const Name(first: 'Bruno', last: 'Lima'),
  avatarColor: 0xFFF4511E,
  lastActive: DateTime.now().subtract(const Duration(minutes: 20)),
);
final User user_3 = User(
  name: const Name(first: 'Carla', last: 'Souza'),
  avatarColor: 0xFF3949AB,
  lastActive: DateTime.now().subtract(const Duration(hours: 2)),
);
final User user_4 = User(
  name: const Name(first: 'Diego', last: 'Martins'),
  avatarColor: 0xFF8E24AA,
  lastActive: DateTime.now().subtract(const Duration(hours: 6)),
);
final User user_5 = User(
  name: const Name(first: 'Elisa', last: 'Pereira'),
  avatarColor: 0xFF43A047,
  lastActive: DateTime.now().subtract(const Duration(days: 1)),
);

final List<User> users = [user_0, user_1, user_2, user_3, user_4, user_5];

final List<Email> emails = [
  Email(
    sender: user_1,
    recipients: [],
    subject: 'Encontro no café',
    content:
        'Oi! Vamos nos encontrar no café amanhã às 10h para revisar o projeto? '
        'Trago os rascunhos impressos.',
  ),
  Email(
    sender: user_2,
    recipients: [],
    subject: 'Fotos da viagem',
    content:
        'Seguem as fotos da viagem do fim de semana. A trilha estava incrível, '
        'precisamos voltar com mais tempo.',
    attachments: [const Attachment(url: 'foto_trilha.jpg')],
  ),
  Email(
    sender: user_3,
    recipients: [],
    subject: 'Reunião de equipe',
    content:
        'Lembrete: reunião de equipe na sexta às 14h. Pauta: planejamento da '
        'próxima sprint e retrospectiva.',
    replies: 2,
  ),
  Email(
    sender: user_4,
    recipients: [],
    subject: 'Livro recomendado',
    content:
        'Terminei aquele livro que você indicou. Muito bom! Tenho outro para '
        'te emprestar na próxima semana.',
  ),
  Email(
    sender: user_5,
    recipients: [],
    subject: 'Aniversário',
    content:
        'Você está convidado para a festa de aniversário no sábado. '
        'Confirme presença até quinta!',
    replies: 5,
  ),
  Email(
    sender: user_1,
    recipients: [],
    subject: 'Relatório final',
    content:
        'O relatório final está pronto para revisão. Me avise se tiver '
        'alguma sugestão antes de enviarmos.',
  ),
];
