import 'package:escala_app/tema.dart';
import 'package:escala_app/telas/login_page.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  Future<void> montar(WidgetTester t, {VoidCallback? aoEntrar}) {
    return t.pumpWidget(
      MaterialApp(
        theme: temaDoApp(),
        home: LoginPage(
          onEntrar: () async {
            aoEntrar?.call();
          },
        ),
      ),
    );
  }

  testWidgets('LG1: mostra o nome público do app', (t) async {
    await montar(t);
    expect(find.text('Servir ao Altar'), findsOneWidget);
  });

  testWidgets('LG2: mostra a frase de apresentação', (t) async {
    await montar(t);
    expect(
      find.text('A escala dos coroinhas, na palma da mão.'),
      findsOneWidget,
    );
  });

  testWidgets('LG3: tocar em Entrar com Google chama onEntrar uma vez', (
    t,
  ) async {
    var chamadas = 0;
    await montar(t, aoEntrar: () => chamadas++);
    await t.tap(find.text('Entrar com Google'));
    await t.pump();
    expect(chamadas, 1);
  });

  testWidgets('LG4: orienta quem entra pela primeira vez', (t) async {
    await montar(t);
    expect(
      find.text('Primeira vez? Peça o código de convite ao coordenador.'),
      findsOneWidget,
    );
  });

  testWidgets('LG5: mostra a logo da paróquia', (t) async {
    await montar(t);
    expect(find.byKey(const Key('logo-da-paroquia')), findsOneWidget);
  });

  testWidgets('LG6: a faixa de cima é amarela', (t) async {
    await montar(t);
    final faixa = t.widget<Container>(find.byKey(const Key('faixa-amarela')));
    expect((faixa.decoration! as BoxDecoration).color, Cores.ouro);
  });

  testWidgets('LG7: o botão Entrar é azul-marinho', (t) async {
    await montar(t);
    final botao = t.widget<FilledButton>(find.byKey(const Key('botao-entrar')));
    expect(botao.style!.backgroundColor!.resolve(<WidgetState>{}), Cores.tinta);
  });

  testWidgets('LG8: numa tela pequena não estoura nem esconde o botão', (
    t,
  ) async {
    t.view.physicalSize = const Size(320, 480);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);

    await montar(t);

    expect(t.takeException(), isNull);
    await t.ensureVisible(find.text('Entrar com Google'));
    expect(find.text('Entrar com Google'), findsOneWidget);
  });
}
