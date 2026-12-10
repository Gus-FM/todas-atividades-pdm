// Avaliação-02 - Implementação de uma Pilha (LIFO: último a entrar, primeiro a sair)
// Executar: dart run pilha.dart

class Pilha<T> {
  final List<T> _elementos = [];

  bool get estaVazia => _elementos.isEmpty;
  int get tamanho => _elementos.length;

  // a) Mostrar topo da pilha
  T? topo() => estaVazia ? null : _elementos.last;

  // b) Empilhar
  void empilhar(T elemento) {
    _elementos.add(elemento);
    print('Empilhado: $elemento');
  }

  // c) Desempilhar
  T? desempilhar() {
    if (estaVazia) {
      print('Pilha vazia: nada para desempilhar.');
      return null;
    }
    final removido = _elementos.removeLast();
    print('Desempilhado: $removido');
    return removido;
  }

  // d) Mostrar todos os elementos (do topo para a base)
  void mostrar() {
    if (estaVazia) {
      print('Pilha: [vazia]');
      return;
    }
    print('Pilha (topo -> base):');
    for (var i = _elementos.length - 1; i >= 0; i--) {
      final marcador = i == _elementos.length - 1 ? '  <- topo' : '';
      print('  | ${_elementos[i]} |$marcador');
    }
    print('  -----');
  }
}

void main() {
  final pilha = Pilha<int>();

  print('=== Pilha inicial ===');
  pilha.mostrar();
  print('Topo: ${pilha.topo() ?? "nenhum"}\n');

  print('=== Empilhando ===');
  pilha.empilhar(10);
  pilha.empilhar(20);
  pilha.empilhar(30);
  pilha.empilhar(40);
  pilha.mostrar();
  print('Topo: ${pilha.topo()}\n');

  print('=== Desempilhando ===');
  pilha.desempilhar();
  pilha.desempilhar();
  pilha.mostrar();
  print('Topo: ${pilha.topo()}\n');

  print('=== Esvaziando ===');
  pilha.desempilhar();
  pilha.desempilhar();
  pilha.desempilhar();
  pilha.mostrar();
}
