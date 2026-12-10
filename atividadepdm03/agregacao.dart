// 14-agregacao.dart
// Agregação e Composição
// Executar: dart run agregacao.dart

import 'dart:convert';

class Dependente {
  late String _nome;

  Dependente(String nome) {
    this._nome = nome;
  }

  Map<String, dynamic> toJson() => {'nome': _nome};
}

class Funcionario {
  late String _nome;
  late List<Dependente> _dependentes;

  Funcionario(String nome, List<Dependente> dependentes) {
    this._nome = nome;
    this._dependentes = dependentes;
  }

  Map<String, dynamic> toJson() => {
        'nome': _nome,
        'dependentes': _dependentes.map((d) => d.toJson()).toList(),
      };
}

class EquipeProjeto {
  late String _nomeProjeto;
  late List<Funcionario> _funcionarios;

  EquipeProjeto(String nomeprojeto, List<Funcionario> funcionarios) {
    _nomeProjeto = nomeprojeto;
    _funcionarios = funcionarios;
  }

  Map<String, dynamic> toJson() => {
        'nomeProjeto': _nomeProjeto,
        'funcionarios': _funcionarios.map((f) => f.toJson()).toList(),
      };
}

void main() {
  // 1. Criar varios objetos Dependentes
  var dep1 = Dependente('Ana Silva');
  var dep2 = Dependente('Pedro Silva');
  var dep3 = Dependente('Lucas Souza');
  var dep4 = Dependente('Mariana Costa');
  var dep5 = Dependente('Julia Costa');

  // 2. Criar varios objetos Funcionario
  // 3. Associar os Dependentes criados aos respectivos funcionarios
  var func1 = Funcionario('Carlos Silva', [dep1, dep2]);
  var func2 = Funcionario('Fernanda Souza', [dep3]);
  var func3 = Funcionario('Roberto Costa', [dep4, dep5]);

  // 4. Criar uma lista de Funcionarios (Coleção Lista)
  var funcionarios = <Funcionario>[func1, func2, func3];

  // 5. Criar um objeto Equipe Projeto chamando o metodo construtor
  //    que da nome ao projeto e insere uma coleção de funcionario
  var equipe = EquipeProjeto('Sistema de Gestão Escolar', funcionarios);

  // 6. Printar no formato JSON o objeto Equipe Projeto.
  var encoder = JsonEncoder.withIndent('  ');
  print(encoder.convert(equipe));
}
