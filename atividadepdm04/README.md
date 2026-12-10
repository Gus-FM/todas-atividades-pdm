# Avaliação-04 — IoT de temperatura com sockets

- `servidor.dart`: servidor TCP que recebe e mostra as leituras no terminal.
- `cliente_iot.dart`: simula um sensor e envia a temperatura a cada 10 segundos (JSON por linha).

## Como executar

Terminal 1:
```
dart run servidor.dart
```

Terminal 2:
```
dart run cliente_iot.dart
```

Tire um print dos dois terminais e salve nesta pasta (ex.: `print-execucao.png`).
