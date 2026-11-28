import 'dart:io';

// Lê a resposta do jogador e só aceita A, B, C ou D.
String lerResposta() {
  while (true) {
    stdout.write('Sua resposta: ');
    String resposta = (stdin.readLineSync() ?? '').trim().toUpperCase();

    if (resposta == 'A' || resposta == 'B' || resposta == 'C' || resposta == 'D') {
      return resposta;
    }

    print('Resposta inválida! Digite A, B, C ou D.');
  }
}

// Retorna a mensagem final de acordo com a quantidade de acertos.
String mensagemFinal(String nome, int acertos, int total) {
  if (acertos == total) {
    return 'Parabéns, $nome! Você acertou tudo, é fera no vôlei!';
  } else if (acertos >= total / 2) {
    return 'Muito bem, $nome! Você conhece bastante sobre vôlei.';
  } else {
    return 'Não foi dessa vez, $nome. Que tal estudar mais um pouco sobre vôlei?';
  }
}
