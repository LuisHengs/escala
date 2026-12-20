import 'package:escala_app/tema.dart';
import 'package:escala_app/telas/estado_vazio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  Future<void> montar(
    WidgetTester t, {
    IconData? icone,
    Widget? filho,
    Widget? acao,
  }) {
    return t.pumpWidget(
      MaterialApp(
        theme: temaDoApp(),
        home: Scaffold(
          body: EstadoVazio(
            icone: icone ?? Icons.church_outlined,
            titulo: 'Nada por aqui.',
            filho: filho,
            acao: acao,
          ),
        ),
      ),
    );
  }

  testWidgets('EV1: mostra o título', (t) async {
    await montar(t);
    expect(find.text('Nada por aqui.'), findsOneWidget);
  });

  testWidgets('EV2: o ícone fica num círculo amarelo-claro', (t) async {
    await montar(t);
    final circulo = t.widget<Container>(
      find.byKey(const Key('circulo-do-icone')),
    );
    final decoracao = circulo.decoration! as BoxDecoration;
    expect(decoracao.color, Cores.ouroSuave);
    expect(decoracao.shape, BoxShape.circle);
    expect(find.byIcon(Icons.church_outlined), findsOneWidget);
  });

  testWidgets('EV3: o título usa a fonte dos títulos (Fraunces, negrito)', (
    t,
  ) async {
    await montar(t);
    final texto = t.widget<Text>(find.text('Nada por aqui.'));
    expect(texto.style?.fontFamily, 'Fraunces');
    expect(texto.style?.fontWeight, FontWeight.w700);
  });

  testWidgets('EV4: aceita outro ícone', (t) async {
    await montar(t, icone: Icons.swap_horiz);
    expect(find.byIcon(Icons.swap_horiz), findsOneWidget);
    expect(find.byIcon(Icons.church_outlined), findsNothing);
  });

  testWidgets('EV5: mostra o conteúdo extra quando existe', (t) async {
    await montar(t, filho: const Text('Um versículo.'));
    expect(find.text('Um versículo.'), findsOneWidget);
  });

  testWidgets('EV6: mostra a ação e ela funciona ao tocar', (t) async {
    var toques = 0;
    await montar(
      t,
      acao: FilledButton(
        onPressed: () => toques++,
        child: const Text('Fazer algo'),
      ),
    );
    await t.tap(find.text('Fazer algo'));
    expect(toques, 1);
  });

  testWidgets('EV7: sem conteúdo extra nem ação, mostra só o essencial', (
    t,
  ) async {
    await montar(t);
    expect(find.byType(FilledButton), findsNothing);
    expect(find.byType(OutlinedButton), findsNothing);
  });

  testWidgets('EV8: numa tela baixa não estoura (rola)', (t) async {
    t.view.physicalSize = const Size(320, 260);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);

    await montar(
      t,
      filho: const Text('Um versículo.'),
      acao: FilledButton(onPressed: () {}, child: const Text('Fazer algo')),
    );

    expect(t.takeException(), isNull);
  });
}
