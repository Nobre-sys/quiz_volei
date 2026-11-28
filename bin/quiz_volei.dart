import 'dart:io';

import 'package:quiz_volei/perguntas.dart';
import 'package:quiz_volei/quiz_volei.dart';

void main() {
  print('========== QUIZ DO VÔLEI ==========');
  print('Bem-vindo! Vamos ver o quanto você sabe sobre vôlei.');

  stdout.write('\nDigite seu nome: ');
  String nome = (stdin.readLineSync() ?? '').trim();

  while (nome.isEmpty) {
    stdout.write('Nome inválido! Digite seu nome: ');
    nome = (stdin.readLineSync() ?? '').trim();
  }

  print('\nBoa sorte, $nome! Responda com A, B, C ou D.');

  List<String> letras = ['A', 'B', 'C', 'D'];
  int acertos = 0;

  for (int i = 0; i < perguntas.length; i++) {
    Map<String, dynamic> pergunta = perguntas[i];
    List<String> alternativas = pergunta['alternativas'];

    print('\nPergunta ${i + 1}: ${pergunta['pergunta']}');
    for (int j = 0; j < alternativas.length; j++) {
      print('${letras[j]}) ${alternativas[j]}');
    }

    String resposta = lerResposta();

    if (resposta == pergunta['correta']) {
      print('Acertou, $nome!');
      acertos++;
    } else {
      print('Errou! A resposta correta era a letra ${pergunta['correta']}.');
    }
  }

  print('\n========== RESULTADO ==========');
  print('$nome, você acertou $acertos de ${perguntas.length} perguntas.');
  print(mensagemFinal(nome, acertos, perguntas.length));
}
