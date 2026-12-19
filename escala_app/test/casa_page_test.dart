// Testes CS1 a CS9: a moldura do app, com a barra de navegação embaixo.
import 'package:escala_app/telas/casa_page.dart';
import 'package:escala_app/tema.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'fakes/fake_escala_repository.dart';

void main() {
  late FakeEscalaRepository repo;

  setUp(() => repo = FakeEscalaRepository());
  tearDown(() => repo.fechar());

  Future<void> montar(WidgetTester t, {bool administrador = false}) async {
    await t.pumpWidget(
      MaterialApp(
        theme: temaDoApp(),
        home: CasaPage(
          repositorio: repo,
          agora: () => DateTime(2026, 11, 22, 10, 0),
          administrador: administrador,
        ),
      ),
    );
    await t.pumpAndSettle();
  }

  // O texto no título da tela que está aberta, e o texto dentro da barra.
  Finder noTopo(String texto) =>
      find.descendant(of: find.byType(AppBar), matching: find.text(texto));
  Finder naBarra(String texto) => find.descendant(
    of: find.byType(NavigationBar),
    matching: find.text(texto),
  );
  int selecionado(WidgetTester t) =>
      t.widget<NavigationBar>(find.byType(NavigationBar)).selectedIndex;

  testWidgets('CS1: quem não é administrador vê três destinos', (t) async {
    await montar(t);

    expect(naBarra('Minha escala'), findsOneWidget);
    expect(naBarra('Missas'), findsOneWidget);
    expect(naBarra('Trocas'), findsOneWidget);
    expect(naBarra('Admin'), findsNothing);
  });

  testWidgets('CS2: o administrador vê também o destino Admin', (t) async {
    await montar(t, administrador: true);

    expect(naBarra('Admin'), findsOneWidget);
  });

  testWidgets('CS3: abre na Minha escala, com o primeiro destino marcado', (
    t,
  ) async {
    await montar(t);

    expect(noTopo('Minha escala'), findsOneWidget);
    expect(selecionado(t), 0);
  });

  testWidgets('CS4: Missas mostra as missas abertas', (t) async {
    await montar(t);

    await t.tap(naBarra('Missas'));
    await t.pumpAndSettle();

    expect(noTopo('Missas abertas'), findsOneWidget);
    expect(find.text('Nenhuma missa aberta no momento.'), findsOneWidget);
    expect(selecionado(t), 1);
  });

  testWidgets('CS5: Trocas mostra as trocas abertas', (t) async {
    await montar(t);

    await t.tap(naBarra('Trocas'));
    await t.pumpAndSettle();

    expect(noTopo('Trocas abertas'), findsOneWidget);
    expect(find.text('Nenhuma troca aberta no momento.'), findsOneWidget);
    expect(selecionado(t), 2);
  });

  testWidgets('CS6: Admin mostra a área de administração', (t) async {
    await montar(t, administrador: true);

    await t.tap(naBarra('Admin'));
    await t.pumpAndSettle();

    expect(find.text('Convites'), findsOneWidget);
    expect(selecionado(t), 3);
  });

  testWidgets('CS7: voltar para a Minha escala recarrega a escala', (t) async {
    await montar(t);
    expect(repo.cargas, 1);

    await t.tap(naBarra('Missas'));
    await t.pumpAndSettle();
    await t.tap(naBarra('Minha escala'));
    await t.pumpAndSettle();

    expect(repo.cargas, 2);
  });

  testWidgets('CS8: cada ida a Missas e a Trocas carrega a lista de novo', (
    t,
  ) async {
    await montar(t);

    await t.tap(naBarra('Missas'));
    await t.pumpAndSettle();
    expect(repo.cargasMissasAbertas, 1);

    await t.tap(naBarra('Trocas'));
    await t.pumpAndSettle();
    expect(repo.cargasDisponiveis, 1);

    await t.tap(naBarra('Missas'));
    await t.pumpAndSettle();
    expect(repo.cargasMissasAbertas, 2);
  });

  testWidgets('CS9: tocar no destino que já está aberto não recarrega nada', (
    t,
  ) async {
    await montar(t);
    expect(repo.cargas, 1);

    await t.tap(naBarra('Minha escala'));
    await t.pumpAndSettle();

    expect(repo.cargas, 1);
  });
}
