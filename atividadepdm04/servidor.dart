// Avaliação-04 - Servidor que recebe as leituras de temperatura do dispositivo IoT.
// Executar primeiro: dart run servidor.dart

import 'dart:convert';
import 'dart:io';

const int porta = 4040;

Future<void> main() async {
  final servidor = await ServerSocket.bind(InternetAddress.anyIPv4, porta);
  print('Servidor de temperatura escutando na porta $porta...');

  // Cada conexão é tratada de forma assíncrona (vários sensores ao mesmo tempo).
  await for (final Socket cliente in servidor) {
    _tratarCliente(cliente);
  }
}

void _tratarCliente(Socket cliente) {
  final origem = '${cliente.remoteAddress.address}:${cliente.remotePort}';
  print('[CONEXÃO] Dispositivo conectado: $origem');

  cliente
      .cast<List<int>>()
      .transform(utf8.decoder)
      .transform(const LineSplitter())
      .listen(
    (linha) {
      try {
        final dados = jsonDecode(linha) as Map<String, dynamic>;
        final hora = DateTime.parse(dados['timestamp'] as String).toLocal();
        final temp = (dados['temperatura'] as num).toStringAsFixed(1);
        print('[${_formatarHora(hora)}] Sensor ${dados['sensor']}: $temp °C');
        cliente.writeln('OK');
      } catch (e) {
        print('[ERRO] Leitura inválida de $origem: $linha');
      }
    },
    onDone: () {
      print('[DESCONEXÃO] Dispositivo desconectado: $origem');
      cliente.destroy();
    },
    onError: (e) {
      print('[ERRO] $origem: $e');
      cliente.destroy();
    },
  );
}

String _formatarHora(DateTime d) =>
    '${d.hour.toString().padLeft(2, '0')}:${d.minute.toString().padLeft(2, '0')}:${d.second.toString().padLeft(2, '0')}';
