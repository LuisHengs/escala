import 'package:material_ui/material_ui.dart';

import '../formatacao.dart';
import '../tema.dart';

const _diasDaSemana = ['SEG', 'TER', 'QUA', 'QUI', 'SEX', 'SÁB', 'DOM'];
const _meses = [
  'JAN', 'FEV', 'MAR', 'ABR', 'MAI', 'JUN',
  'JUL', 'AGO', 'SET', 'OUT', 'NOV', 'DEZ', //
];

/// O cartão de uma missa: o bloco amarelo da data, a hora em destaque, o
/// local, as [etiquetas] (função, estado) e um [rodape] para avisos e botões.
/// É o mesmo cartão em Minha escala, Missas abertas e Trocas abertas.
class CartaoDeMissa extends StatelessWidget {
  final DateTime inicio;
  final String local;
  final List<Widget> etiquetas;
  final Widget? rodape;

  const CartaoDeMissa({
    super.key,
    required this.inicio,
    required this.local,
    this.etiquetas = const [],
    this.rodape,
  });

  @override
  Widget build(BuildContext context) {
    final estilos = Theme.of(context).textTheme;
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                _BlocoDaData(inicio),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        formatarHora(inicio),
                        style: estilos.titleMedium?.copyWith(
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Row(
                        children: [
                          const Icon(
                            Icons.place_outlined,
                            size: 18,
                            color: Cores.tinta2,
                          ),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              local,
                              style: estilos.bodyMedium?.copyWith(
                                color: Cores.tinta2,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                      if (etiquetas.isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.only(top: 8),
                          child: Wrap(
                            spacing: 6,
                            runSpacing: 6,
                            children: etiquetas,
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
            if (rodape != null)
              Padding(padding: const EdgeInsets.only(top: 12), child: rodape),
          ],
        ),
      ),
    );
  }
}

class _BlocoDaData extends StatelessWidget {
  final DateTime data;

  const _BlocoDaData(this.data);

  @override
  Widget build(BuildContext context) {
    final estilos = Theme.of(context).textTheme;
    final pequeno = estilos.labelSmall?.copyWith(
      fontSize: 12,
      fontWeight: FontWeight.w800,
      letterSpacing: 0.7,
      color: Cores.tinta,
    );
    return Container(
      key: const Key('bloco-da-data'),
      width: 64,
      height: 76,
      decoration: BoxDecoration(
        color: Cores.ouro,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(_diasDaSemana[data.weekday - 1], style: pequeno),
          Text(
            '${data.day}',
            style: estilos.titleLarge?.copyWith(
              fontSize: 28,
              height: 1.1,
              color: Cores.tinta,
            ),
          ),
          Text(_meses[data.month - 1], style: pequeno),
        ],
      ),
    );
  }
}

/// Os tons das etiquetas: neutra (função), verde (confirmado), azul (troca) e
/// âmbar (aviso, como "Em andamento").
enum TomDaEtiqueta { neutra, ok, troca, aviso }

/// Uma etiqueta pequena do cartão de missa.
class EtiquetaDeMissa extends StatelessWidget {
  final String texto;
  final TomDaEtiqueta tom;
  final IconData? icone;

  const EtiquetaDeMissa(
    this.texto, {
    super.key,
    this.tom = TomDaEtiqueta.neutra,
    this.icone,
  });

  @override
  Widget build(BuildContext context) {
    final (fundo, letra) = switch (tom) {
      TomDaEtiqueta.neutra => (const Color(0xFFEFEBE0), Cores.tinta),
      TomDaEtiqueta.ok => (Cores.verdeSuave, Cores.verde),
      TomDaEtiqueta.troca => (Cores.azulSuave, Cores.azul),
      TomDaEtiqueta.aviso => (Cores.ouroSuave, Cores.ouroTexto),
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: fundo,
        borderRadius: BorderRadius.circular(13),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icone != null) ...[
            Icon(icone, size: 14, color: letra),
            const SizedBox(width: 5),
          ],
          Text(
            texto,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: letra,
            ),
          ),
        ],
      ),
    );
  }
}
