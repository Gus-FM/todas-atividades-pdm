// Avaliação-04 - Cliente que simula um dispositivo IoT com sensor de temperatura.
// A cada 10 segundos envia uma leitura ao servidor.
// Executar (com o servidor já rodando): dart run cliente_iot.dart

import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';

const String host = '127.0.0.1';
const int porta = 4040;
const Duration intervalo = Duration(seconds: 10);
const String idSensor = 'IOT-TEMP-01';

final _random = Random();
double _temperaturaAtual = 25.0;

/// Simula a leitura do sensor: variação pequena em torno do valor anterior.
Future<double> lerSensor() async {
  await Future.delayed(const Duration(milliseconds: 200)); // tempo de leitura
  _temperaturaAtual += (_random.nextDouble() - 0.5) * 2; // -1.0 a +1.0
  _temperaturaAtual = _temperaturaAtual.clamp(15.0, 40.0);
  return _temperaturaAtual;
}

Future<void> main() async {
  final Socket socket;
  try {
    socket = await Socket.connect(host, porta);
  } on SocketException catch (e) {
    print('Não foi possível conectar ao servidor em $host:$porta: ${e.message}');
    exit(1);
  }
  print('Dispositivo $idSensor conectado ao servidor $host:$porta');

  // Escuta as confirmações do servidor de forma assíncrona.
  socket.cast<List<int>>().transform(utf8.decoder).listen(
    (resp) => print('  <- servidor: ${resp.trim()}'),
    onDone: () {
      print('Servidor encerrou a conexão.');
      exit(0);
    },
  );

  Future<void> enviarLeitura() async {
    final temperatura = await lerSensor();
    final leitura = {
      'sensor': idSensor,
      'temperatura': double.parse(temperatura.toStringAsFixed(2)),
      'timestamp': DateTime.now().toUtc().toIso8601String(),
    };
    socket.writeln(jsonEncode(leitura));
    print('-> enviado: ${temperatura.toStringAsFixed(1)} °C');
  }

  await enviarLeitura(); // primeira leitura imediata
  Timer.periodic(intervalo, (_) => enviarLeitura());
}
