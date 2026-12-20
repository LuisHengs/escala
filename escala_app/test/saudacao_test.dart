import 'package:escala_app/telas/minha_escala_page.dart';
import 'package:escala_app/tema.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'fakes/fake_escala_repository.dart';

void main() {
  late FakeEscalaRepository repo;

  setUp(() => repo = FakeEscalaRepository());
  tearDown(() => repo.fechar());

  Future<void> montar(WidgetTester t) async {
    await t.pumpWidget(
      MaterialApp(
        theme: temaDoApp(),
        home: MinhaEscalaPage(repositorio: repo),
      ),
    );
    await t.pumpAndSettle();
  }

  testWidgets('SD1: mostra a saudação com o primeiro nome', (t) async {
    repo.nomeDoUsuario = 'Henrique Silva';
    await montar(t);
    expect(find.text('Paz e bem, Henrique'), findsOneWidget);
    expect(find.text('Minha escala'), findsOneWidget);
  });

  testWidgets('SD2: o menu da conta mostra a inicial do nome', (t) async {
    repo.nomeDoUsuario = 'henrique silva';
    await montar(t);
    expect(
      find.descendant(of: find.byTooltip('Conta'), matching: find.text('H')),
      findsOneWidget,
    );
  });

  testWidgets('SD3: se o nome falhar, a tela funciona sem a saudação', (
    t,
  ) async {
    repo.erroAoCarregarNome = Exception('falha de rede');
    await montar(t);

    expect(t.takeException(), isNull);
    expect(find.textContaining('Paz e bem'), findsNothing);
    expect(find.text('Minha escala'), findsOneWidget);
    expect(find.byType(SnackBar), findsNothing);
    expect(
      find.descendant(
        of: find.byTooltip('Conta'),
        matching: find.byIcon(Icons.account_circle_outlined),
      ),
      findsOneWidget,
    );
  });

  testWidgets('SD4: o Sair continua funcionando pelo menu da conta', (t) async {
    await montar(t);
    await t.tap(find.byTooltip('Conta'));
    await t.pumpAndSettle();
    await t.tap(find.text('Sair'));
    await t.pump();
    expect(repo.chamadasSair, 1);
  });

  testWidgets('SD5: o nome é pedido uma vez só', (t) async {
    await montar(t);
    expect(repo.cargasNome, 1);
  });
}
