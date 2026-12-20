import 'package:escala_app/tema.dart';
import 'package:escala_app/telas/largura_maxima.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  const chave = Key('conteudo');

  Future<void> montar(WidgetTester t, {required Size tela, double? maxima}) {
    t.view.physicalSize = tela;
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
    return t.pumpWidget(
      MaterialApp(
        theme: temaDoApp(),
        home: maxima == null
            ? const LarguraMaxima(child: SizedBox.expand(key: chave))
            : LarguraMaxima(
                maxima: maxima,
                child: const SizedBox.expand(key: chave),
              ),
      ),
    );
  }

  testWidgets('LM1: em tela larga, o conteúdo para em 600', (t) async {
    await montar(t, tela: const Size(1200, 800));
    expect(t.getSize(find.byKey(chave)).width, 600);
  });

  testWidgets('LM2: em tela estreita, o conteúdo ocupa tudo', (t) async {
    await montar(t, tela: const Size(400, 800));
    expect(t.getSize(find.byKey(chave)).width, 400);
  });

  testWidgets('LM3: em tela larga, o conteúdo fica centralizado', (t) async {
    await montar(t, tela: const Size(1200, 800));
    expect(t.getTopLeft(find.byKey(chave)).dx, 300);
  });

  testWidgets('LM4: a altura continua ocupando a tela toda', (t) async {
    await montar(t, tela: const Size(1200, 800));
    expect(t.getSize(find.byKey(chave)).height, 800);
  });

  testWidgets('LM5: o fundo ao redor é creme', (t) async {
    await montar(t, tela: const Size(1200, 800));
    final fundo = t.widget<ColoredBox>(find.byKey(const Key('fundo-lateral')));
    expect(fundo.color, Cores.creme);
  });

  testWidgets('LM6: aceita outra largura máxima', (t) async {
    await montar(t, tela: const Size(1200, 800), maxima: 500);
    expect(t.getSize(find.byKey(chave)).width, 500);
  });
}
