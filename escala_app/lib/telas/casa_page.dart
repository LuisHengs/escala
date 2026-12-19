import 'package:material_ui/material_ui.dart';

import '../data/escala_repository.dart';
import 'admin_page.dart';
import 'minha_escala_page.dart';
import 'missas_abertas_page.dart';
import 'trocas_disponiveis_page.dart';

/// A moldura do app depois do login: a barra de navegação embaixo e, em cima
/// dela, a tela do destino escolhido (Minha escala, Missas, Trocas e, só para
/// o administrador, Admin).
///
/// Cada vez que o destino muda, a tela é montada de novo, então a lista vem
/// atualizada do banco. O app só esconde o destino Admin de quem não é
/// administrador: quem protege de verdade é o banco.
class CasaPage extends StatefulWidget {
  final EscalaRepository repositorio;

  /// A hora atual entra por parâmetro para os testes controlarem o prazo.
  final DateTime Function() agora;

  final bool administrador;

  const CasaPage({
    super.key,
    required this.repositorio,
    this.agora = DateTime.now,
    this.administrador = false,
  });

  @override
  State<CasaPage> createState() => _CasaPageState();
}

class _CasaPageState extends State<CasaPage> {
  int _indice = 0;

  Widget _tela() => switch (_indice) {
    0 => MinhaEscalaPage(repositorio: widget.repositorio, agora: widget.agora),
    1 => MissasAbertasPage(repositorio: widget.repositorio),
    2 => TrocasDisponiveisPage(repositorio: widget.repositorio),
    _ => AdminPage(repositorio: widget.repositorio),
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _tela(),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _indice,
        onDestinationSelected: (i) {
          if (i != _indice) setState(() => _indice = i);
        },
        destinations: [
          const NavigationDestination(
            icon: Icon(Icons.calendar_month_outlined),
            selectedIcon: Icon(Icons.calendar_month),
            label: 'Minha escala',
          ),
          const NavigationDestination(
            icon: Icon(Icons.event_available_outlined),
            selectedIcon: Icon(Icons.event_available),
            label: 'Missas',
          ),
          const NavigationDestination(
            icon: Icon(Icons.swap_horiz),
            label: 'Trocas',
          ),
          if (widget.administrador)
            const NavigationDestination(
              icon: Icon(Icons.shield_outlined),
              selectedIcon: Icon(Icons.shield),
              label: 'Admin',
            ),
        ],
      ),
    );
  }
}
