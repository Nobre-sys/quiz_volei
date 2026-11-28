import 'package:quiz_volei/perguntas.dart';
import 'package:quiz_volei/quiz_volei.dart';
import 'package:test/test.dart';

void main() {
  test('quiz tem pelo menos cinco perguntas', () {
    expect(perguntas.length >= 5, true);
  });

  test('mensagem final quando acerta tudo', () {
    expect(mensagemFinal('Ana', 5, 5), contains('acertou tudo'));
  });
}
