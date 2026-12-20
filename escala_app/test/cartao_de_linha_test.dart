import 'package:escala_app/tema.dart';
import 'package:escala_app/telas/cartao_de_linha.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  Future<void> montar(
    WidgetTester t, {
    String? subtitulo,
    Widget? trailing,
    VoidCallback? aoTocar,
  }) {
    return t.pumpWidget(
      MaterialApp(
        theme: temaDoApp(),
        home: Scaffold(
          body: CartaoDeLinha(
            icone: Icons.church_outlined,
            titulo: 'Matriz',
            subtitulo: subtitulo,
            trailing: trailing,
            aoTocar: aoTocar,
          ),
        ),
      ),
    );
  }

  testWidgets('CL1: mostra o título', (t) async {
    await montar(t);
    expect(find.text('Matriz'), findsOneWidget);
  });

  testWidgets('CL2: mostra a descrição só quando existe', (t) async {
    await montar(t, subtitulo: 'Igreja principal');
    expect(find.text('Igreja principal'), findsOneWidget);

    await montar(t);
    expect(find.text('Igreja principal'), findsNothing);
  });

  testWidgets('CL3: o ícone fica num quadradinho amarelo-claro', (t) async {
    await montar(t);
    final tile = t.widget<Container>(find.byKey(const Key('icone-da-linha')));
    expect((tile.decoration! as BoxDecoration).color, Cores.ouroSuave);
    expect(find.byIcon(Icons.church_outlined), findsOneWidget);
  });

  testWidgets('CL4: tocar no cartão chama aoTocar', (t) async {
    var toques = 0;
    await montar(t, aoTocar: () => toques++);
    await t.tap(find.text('Matriz'));
    expect(toques, 1);
  });

  testWidgets('CL5: mostra o item da direita quando existe', (t) async {
    await montar(t, trailing: const Icon(Icons.chevron_right));
    expect(find.byIcon(Icons.chevron_right), findsOneWidget);
  });

  testWidgets('CL6: é um cartão que ainda contém um ListTile', (t) async {
    await montar(t);
    expect(
      find.descendant(
        of: find.byType(Card),
        matching: find.widgetWithText(ListTile, 'Matriz'),
      ),
      findsOneWidget,
    );
  });

  testWidgets('CL7: o título é em negrito forte', (t) async {
    await montar(t);
    final texto = t.widget<Text>(find.text('Matriz'));
    expect(texto.style?.fontWeight, FontWeight.w800);
  });
}
