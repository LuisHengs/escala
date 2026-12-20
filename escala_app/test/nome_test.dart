import 'package:escala_app/formatacao.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('NM1: primeiroNome pega só a primeira palavra', () {
    expect(primeiroNome('Henrique Silva Santos'), 'Henrique');
  });

  test('NM2: primeiroNome ignora espaços sobrando', () {
    expect(primeiroNome('  Maria   da Silva '), 'Maria');
  });

  test('NM3: primeiroNome de texto vazio é vazio', () {
    expect(primeiroNome('   '), '');
  });

  test('NM4: inicialDoNome devolve a primeira letra em maiúscula', () {
    expect(inicialDoNome('henrique silva'), 'H');
    expect(inicialDoNome('  ana'), 'A');
  });

  test('NM5: inicialDoNome de texto vazio é vazio', () {
    expect(inicialDoNome(''), '');
  });
}
