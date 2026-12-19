// Testes TE1 a TE8: o tema central do app (cores, botões, cartões, barra).
// Não testam telas: só conferem que as decisões visuais ficaram num lugar só.
import 'package:escala_app/tema.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  final tema = temaDoApp();

  test(
    'TE1: azul-noite como cor principal e amarelo do logo como destaque',
    () {
      expect(tema.colorScheme.primary, Cores.tinta);
      expect(tema.colorScheme.onPrimary, Colors.white);
      expect(tema.colorScheme.secondary, Cores.ouro);
      expect(tema.colorScheme.onSecondary, Cores.tinta);
    },
  );

  test('TE2: fundo creme e Material 3', () {
    expect(tema.useMaterial3, isTrue);
    expect(tema.scaffoldBackgroundColor, Cores.creme);
  });

  test(
    'TE3: o botão principal é amarelo com texto azul-noite, 48 de altura',
    () {
      final estilo = tema.filledButtonTheme.style!;
      expect(estilo.backgroundColor!.resolve({}), Cores.ouro);
      expect(estilo.foregroundColor!.resolve({}), Cores.tinta);
      expect(estilo.minimumSize!.resolve({})!.height, 48);
    },
  );

  test('TE4: o botão secundário tem contorno azul-noite, 48 de altura', () {
    final estilo = tema.outlinedButtonTheme.style!;
    expect(estilo.foregroundColor!.resolve({}), Cores.tinta);
    expect(estilo.side!.resolve({})!.color, Cores.tinta);
    expect(estilo.minimumSize!.resolve({})!.height, 48);
  });

  test('TE5: cartões brancos, cantos de 20 e borda fina', () {
    final cartao = tema.cardTheme;
    expect(cartao.color, Colors.white);
    final forma = cartao.shape! as RoundedRectangleBorder;
    expect(forma.borderRadius, BorderRadius.circular(20));
    expect(forma.side.color, Cores.linha);
  });

  test('TE6: a barra do topo some no fundo, sem sombra', () {
    final barra = tema.appBarTheme;
    expect(barra.backgroundColor, Cores.creme);
    expect(barra.elevation, 0);
    expect(barra.scrolledUnderElevation, 0);
  });

  test('TE7: a barra de navegação tem fundo branco e indicador amarelo', () {
    final nav = tema.navigationBarTheme;
    expect(nav.backgroundColor, Colors.white);
    expect(nav.indicatorColor, Cores.ouro);
  });

  test(
    'TE8: cores de estado: verde, azul e âmbar, cada uma com fundo suave',
    () {
      expect(Cores.verde, isNot(Cores.verdeSuave));
      expect(Cores.azul, isNot(Cores.azulSuave));
      expect(Cores.ouroTexto, isNot(Cores.ouroSuave));
    },
  );
}
