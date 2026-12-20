import 'package:material_ui/material_ui.dart';

import '../tema.dart';

/// O aviso de "nada por aqui": um ícone num círculo amarelo-claro, o título
/// e, se houver, um conteúdo extra (como o versículo do dia) e uma ação.
/// É o mesmo visual nas telas vazias do app.
class EstadoVazio extends StatelessWidget {
  final IconData icone;
  final String titulo;
  final Widget? filho;
  final Widget? acao;

  const EstadoVazio({
    super.key,
    this.icone = Icons.church_outlined,
    required this.titulo,
    this.filho,
    this.acao,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              key: const Key('circulo-do-icone'),
              width: 128,
              height: 128,
              decoration: const BoxDecoration(
                color: Cores.ouroSuave,
                shape: BoxShape.circle,
              ),
              child: Icon(icone, size: 64, color: Cores.tinta),
            ),
            const SizedBox(height: 28),
            Text(
              titulo,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontFamily: 'Fraunces',
                fontSize: 22,
                height: 1.27,
                fontWeight: FontWeight.w700,
                color: Cores.tinta,
              ),
            ),
            if (filho != null) ...[const SizedBox(height: 22), filho!],
            if (acao != null) ...[const SizedBox(height: 34), acao!],
          ],
        ),
      ),
    );
  }
}
