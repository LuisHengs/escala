import 'package:material_ui/material_ui.dart';

import '../tema.dart';

/// Limita a largura do app (600 por padrão) e centraliza. No celular não
/// muda nada; no computador, o app vira uma coluna no meio da tela, com o
/// fundo creme dos lados, em vez de esticar de ponta a ponta.
class LarguraMaxima extends StatelessWidget {
  final double maxima;
  final Widget child;

  const LarguraMaxima({super.key, this.maxima = 600, required this.child});

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      key: const Key('fundo-lateral'),
      color: Cores.creme,
      child: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxima),
          child: child,
        ),
      ),
    );
  }
}
