// Testes CD1 a CD8: o cartão de missa (data em destaque, hora grande, local,
// etiquetas e rodapé). É o mesmo cartão em Minha escala, Missas abertas e
// Trocas abertas.
import 'package:escala_app/formatacao.dart';
import 'package:escala_app/tema.dart';
import 'package:escala_app/telas/cartao_de_missa.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

// 20/12/2026 é um domingo.
final _domingo = DateTime(2026, 12, 20, 19, 0);

Widget _app(Widget filho) => MaterialApp(
  theme: temaDoApp(),
  home: Scaffold(body: SingleChildScrollView(child: filho)),
);

void main() {
  testWidgets('CD1: o bloco da data mostra dia da semana, dia e mês', (
    tester,
  ) async {
    await tester.pumpWidget(
      _app(CartaoDeMissa(inicio: _domingo, local: 'Matriz')),
    );

    expect(find.text('DOM'), findsOneWidget);
    expect(find.text('20'), findsOneWidget);
    expect(find.text('DEZ'), findsOneWidget);
  });

  testWidgets('CD2: a hora aparece em destaque, com dois dígitos', (
    tester,
  ) async {
    await tester.pumpWidget(
      _app(CartaoDeMissa(inicio: _domingo, local: 'Matriz')),
    );

    expect(find.text('19:00'), findsOneWidget);
  });

  testWidgets('CD3: o local aparece', (tester) async {
    await tester.pumpWidget(
      _app(CartaoDeMissa(inicio: _domingo, local: 'Capela São José')),
    );

    expect(find.text('Capela São José'), findsOneWidget);
  });

  testWidgets('CD4: as etiquetas aparecem todas', (tester) async {
    await tester.pumpWidget(
      _app(
        CartaoDeMissa(
          inicio: _domingo,
          local: 'Matriz',
          etiquetas: const [Text('Sino'), Text('Troca aberta')],
        ),
      ),
    );

    expect(find.text('Sino'), findsOneWidget);
    expect(find.text('Troca aberta'), findsOneWidget);
  });

  testWidgets('CD5: o rodapé aparece quando existe e some quando não', (
    tester,
  ) async {
    await tester.pumpWidget(
      _app(
        CartaoDeMissa(
          inicio: _domingo,
          local: 'Matriz',
          rodape: const Text('rodapé de teste'),
        ),
      ),
    );
    expect(find.text('rodapé de teste'), findsOneWidget);

    await tester.pumpWidget(
      _app(CartaoDeMissa(inicio: _domingo, local: 'Matriz')),
    );
    expect(find.text('rodapé de teste'), findsNothing);
  });

  testWidgets('CD6: o bloco da data é amarelo (o amarelo do logo)', (
    tester,
  ) async {
    await tester.pumpWidget(
      _app(CartaoDeMissa(inicio: _domingo, local: 'Matriz')),
    );

    final bloco = tester.widget<Container>(
      find.byKey(const Key('bloco-da-data')),
    );
    expect((bloco.decoration! as BoxDecoration).color, Cores.ouro);
  });

  testWidgets('CD7: os doze meses e o sábado com acento', (tester) async {
    const meses = [
      'JAN', 'FEV', 'MAR', 'ABR', 'MAI', 'JUN',
      'JUL', 'AGO', 'SET', 'OUT', 'NOV', 'DEZ', //
    ];
    for (var mes = 1; mes <= 12; mes++) {
      await tester.pumpWidget(
        _app(CartaoDeMissa(inicio: DateTime(2027, mes, 15, 8), local: 'X')),
      );
      expect(find.text(meses[mes - 1]), findsOneWidget, reason: 'mês $mes');
    }

    // 26/12/2026 é um sábado.
    await tester.pumpWidget(
      _app(CartaoDeMissa(inicio: DateTime(2026, 12, 26, 18), local: 'X')),
    );
    expect(find.text('SÁB'), findsOneWidget);
  });

  test('CD8: formatarHora usa dois dígitos', () {
    expect(formatarHora(DateTime(2026, 12, 20, 7, 5)), '07:05');
    expect(formatarHora(DateTime(2026, 12, 20, 19, 0)), '19:00');
  });
}
