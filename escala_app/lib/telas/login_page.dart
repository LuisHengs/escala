import 'package:material_ui/material_ui.dart';

import '../tema.dart';

/// A primeira tela de quem ainda não entrou: logo da paróquia numa faixa
/// amarela, o nome do app e o botão de entrar com o Google.
class LoginPage extends StatelessWidget {
  final Future<void> Function() onEntrar;

  const LoginPage({super.key, required this.onEntrar});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            const _Faixa(),
            Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 480),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(28, 32, 28, 32),
                  child: Column(
                    children: [
                      const Text(
                        'Servir ao Altar',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontFamily: 'Fraunces',
                          fontSize: 36,
                          height: 1.17,
                          fontWeight: FontWeight.w700,
                          color: Cores.tinta,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'A escala dos coroinhas, na palma da mão.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontFamily: 'Nunito',
                          fontSize: 17,
                          height: 1.4,
                          fontWeight: FontWeight.w600,
                          color: Cores.tinta2,
                        ),
                      ),
                      const SizedBox(height: 32),
                      FilledButton(
                        key: const Key('botao-entrar'),
                        onPressed: onEntrar,
                        style: FilledButton.styleFrom(
                          backgroundColor: Cores.tinta,
                          foregroundColor: Colors.white,
                          minimumSize: const Size.fromHeight(54),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            _SeloG(),
                            SizedBox(width: 12),
                            Flexible(
                              child: Text(
                                'Entrar com Google',
                                textAlign: TextAlign.center,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 22),
                      const Text(
                        'Primeira vez? Peça o código de convite ao coordenador.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontFamily: 'Nunito',
                          fontSize: 14,
                          height: 1.4,
                          fontWeight: FontWeight.w600,
                          color: Cores.tinta2,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Faixa extends StatelessWidget {
  const _Faixa();

  @override
  Widget build(BuildContext context) {
    return Container(
      key: const Key('faixa-amarela'),
      width: double.infinity,
      height: 340,
      alignment: Alignment.center,
      decoration: const BoxDecoration(
        color: Cores.ouro,
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(40)),
      ),
      child: Container(
        width: 220,
        height: 220,
        decoration: const BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Color(0x2E1F2A44),
              blurRadius: 30,
              offset: Offset(0, 10),
            ),
          ],
        ),
        child: ClipOval(
          child: Image.asset(
            'assets/imagens/logo.png',
            key: const Key('logo-da-paroquia'),
            width: 220,
            height: 220,
            fit: BoxFit.cover,
            semanticLabel: 'Logo da paróquia',
            errorBuilder: (context, erro, pilha) =>
                const Icon(Icons.church_outlined, size: 80, color: Cores.tinta),
          ),
        ),
      ),
    );
  }
}

/// O "G" branco redondo ao lado do texto do botão.
class _SeloG extends StatelessWidget {
  const _SeloG();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 26,
      height: 26,
      alignment: Alignment.center,
      decoration: const BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
      ),
      child: const Text(
        'G',
        style: TextStyle(
          fontFamily: 'Nunito',
          fontSize: 15,
          fontWeight: FontWeight.w800,
          color: Cores.tinta,
        ),
      ),
    );
  }
}
