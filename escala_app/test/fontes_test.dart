// Testes FT1 a FT7: as letras do app (Fraunces nos títulos, Nunito no resto).
import 'dart:io';

import 'package:escala_app/tema.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

const _arquivos = [
  'assets/fonts/Nunito-Regular.ttf',
  'assets/fonts/Nunito-SemiBold.ttf',
  'assets/fonts/Nunito-Bold.ttf',
  'assets/fonts/Nunito-ExtraBold.ttf',
  'assets/fonts/Fraunces_72pt-SemiBold.ttf',
  'assets/fonts/Fraunces_72pt-Bold.ttf',
];

void main() {
  final tema = temaDoApp();

  test('FT1: o pubspec declara as duas famílias e os seis arquivos', () {
    final pubspec = File('pubspec.yaml').readAsStringSync();
    expect(pubspec, contains('family: Nunito'));
    expect(pubspec, contains('family: Fraunces'));
    for (final arquivo in _arquivos) {
      expect(pubspec, contains(arquivo), reason: 'faltou declarar $arquivo');
    }
  });

  test('FT2: os seis arquivos de letra existem na pasta assets/fonts', () {
    for (final arquivo in _arquivos) {
      expect(File(arquivo).existsSync(), isTrue, reason: 'não achei $arquivo');
    }
  });

  test('FT3: o texto comum usa Nunito', () {
    expect(tema.textTheme.bodyMedium!.fontFamily, 'Nunito');
    expect(tema.textTheme.bodyLarge!.fontFamily, 'Nunito');
    expect(tema.textTheme.labelLarge!.fontFamily, 'Nunito');
  });

  test('FT4: os títulos grandes usam Fraunces', () {
    expect(tema.textTheme.headlineLarge!.fontFamily, 'Fraunces');
    expect(tema.textTheme.headlineMedium!.fontFamily, 'Fraunces');
    expect(tema.textTheme.headlineSmall!.fontFamily, 'Fraunces');
    expect(tema.textTheme.titleLarge!.fontFamily, 'Fraunces');
  });

  test('FT5: títulos de lista e de cartão continuam em Nunito', () {
    expect(tema.textTheme.titleMedium!.fontFamily, 'Nunito');
    expect(tema.textTheme.titleSmall!.fontFamily, 'Nunito');
  });

  test('FT6: o título da barra do topo é Fraunces em negrito', () {
    final estilo = tema.appBarTheme.titleTextStyle!;
    expect(estilo.fontFamily, 'Fraunces');
    expect(estilo.fontWeight, FontWeight.w700);
    expect(estilo.color, Cores.tinta);
  });

  test('FT7: o texto dos botões é Nunito extra-negrito', () {
    final estilo = tema.filledButtonTheme.style!.textStyle!.resolve({})!;
    expect(estilo.fontFamily, 'Nunito');
    expect(estilo.fontWeight, FontWeight.w800);
  });
}
