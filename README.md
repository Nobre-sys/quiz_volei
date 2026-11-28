# Quiz do Vôlei

**Integrante:** Juão Pedro Nobre Rodrigues de Sousa

**Trilha:** Mobile

## Sobre o quiz

Jogo de perguntas e respostas sobre vôlei feito em Dart, que roda no terminal.

O jogador digita o nome, responde 5 perguntas com as alternativas A, B, C ou D e no final vê quantas acertou e uma mensagem de acordo com o desempenho.

**Tema:** Vôlei

### Exemplo de pergunta

```
Pergunta 1: Quantos jogadores de cada time ficam em quadra no vôlei?
A) Cinco
B) Seis
C) Sete
D) Oito
```

Resposta correta: **B**

## Como executar

Dentro da pasta do projeto, rode:

```
dart run
```

## Organização

- `bin/quiz_volei.dart`: código principal do jogo
- `lib/perguntas.dart`: lista com as perguntas
- `lib/quiz_volei.dart`: funções para ler a resposta e mostrar a mensagem final
