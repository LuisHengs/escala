import 'package:material_ui/material_ui.dart';

import '../data/escala_repository.dart';
import 'convites_page.dart';
import 'locais_page.dart';
import 'missas_page.dart';
import 'pendencias_em_atraso_page.dart';
import 'pessoas_page.dart';
import 'cartao_de_linha.dart';

/// O menu da área de administração. Cada item abre uma tela; novos itens
/// entram aqui conforme as telas ficam prontas.
///
/// O app só mostra o caminho até aqui para administradores, mas quem protege
/// de verdade é o banco: cada função confere o papel de quem chama.
class AdminPage extends StatelessWidget {
  final EscalaRepository repositorio;

  const AdminPage({super.key, required this.repositorio});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Administração')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          CartaoDeLinha(
            icone: Icons.vpn_key_outlined,
            titulo: 'Convites',
            subtitulo: 'Gerar o código de acesso de um coroinha',
            trailing: const Icon(Icons.chevron_right),
            aoTocar: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => ConvitesPage(repositorio: repositorio),
              ),
            ),
          ),
          CartaoDeLinha(
            icone: Icons.church_outlined,
            titulo: 'Locais',
            subtitulo: 'Igrejas e capelas onde há missa',
            trailing: const Icon(Icons.chevron_right),
            aoTocar: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => LocaisPage(repositorio: repositorio),
              ),
            ),
          ),
          CartaoDeLinha(
            icone: Icons.event_outlined,
            titulo: 'Missas',
            subtitulo: 'Horários e locais das próximas missas',
            trailing: const Icon(Icons.chevron_right),
            aoTocar: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => MissasPage(repositorio: repositorio),
              ),
            ),
          ),
          CartaoDeLinha(
            icone: Icons.warning_amber_outlined,
            titulo: 'Pendências em atraso',
            subtitulo: 'Coroinhas que ainda não confirmaram presença no prazo',
            trailing: const Icon(Icons.chevron_right),
            aoTocar: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) =>
                    PendenciasEmAtrasoPage(repositorio: repositorio),
              ),
            ),
          ),
          CartaoDeLinha(
            icone: Icons.people_outline,
            titulo: 'Pessoas',
            subtitulo: 'Ativar, desativar e mudar o papel',
            trailing: const Icon(Icons.chevron_right),
            aoTocar: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => PessoasPage(repositorio: repositorio),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
