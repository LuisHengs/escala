import 'package:material_ui/material_ui.dart';

import '../tema.dart';

/// Uma linha de lista no formato de cartão: ícone num quadradinho
/// amarelo-claro, título, descrição opcional e, à direita, uma seta ou um
/// menu. Por dentro continua sendo um [ListTile].
class CartaoDeLinha extends StatelessWidget {
  final IconData icone;
  final String titulo;
  final String? subtitulo;
  final Widget? trailing;
  final VoidCallback? aoTocar;

  const CartaoDeLinha({
    super.key,
    required this.icone,
    required this.titulo,
    this.subtitulo,
    this.trailing,
    this.aoTocar,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        onTap: aoTocar,
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        leading: Container(
          key: const Key('icone-da-linha'),
          width: 44,
          height: 44,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: Cores.ouroSuave,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icone, color: Cores.tinta),
        ),
        title: Text(
          titulo,
          style: const TextStyle(
            fontFamily: 'Nunito',
            fontSize: 16,
            fontWeight: FontWeight.w800,
            color: Cores.tinta,
          ),
        ),
        subtitle: subtitulo == null
            ? null
            : Text(
                subtitulo!,
                style: const TextStyle(
                  fontFamily: 'Nunito',
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Cores.tinta2,
                ),
              ),
        trailing: trailing,
      ),
    );
  }
}
