import 'package:escala_core/escala_core.dart';
import 'package:material_ui/material_ui.dart';

import '../data/escala_repository.dart';
import '../data/item_escala.dart';
import '../formatacao.dart';
import 'missas_abertas_page.dart';
import '../mensagem_de_erro.dart';
import '../data/mensagens.dart';
import '../tema.dart';
import 'cartao_de_missa.dart';
import 'estado_vazio.dart';

/// As próximas missas de quem está logado, com a situação da presença, o
/// botão de confirmar e o pedido de troca.
class MinhaEscalaPage extends StatefulWidget {
  final EscalaRepository repositorio;

  /// A hora atual entra por parâmetro para os testes controlarem o prazo.
  final DateTime Function() agora;

  const MinhaEscalaPage({
    super.key,
    required this.repositorio,
    this.agora = DateTime.now,
  });

  @override
  State<MinhaEscalaPage> createState() => _MinhaEscalaPageState();
}

class _MinhaEscalaPageState extends State<MinhaEscalaPage> {
  /// O nome de quem está logado. Só enfeita (saudação e inicial): se não
  /// vier, a tela segue sem ele.
  String? _nome;

  @override
  void initState() {
    super.initState();
    _carregarNome().ignore();
  }

  Future<void> _carregarNome() async {
    try {
      final nome = await widget.repositorio.meuNome();
      if (!mounted) return;
      setState(() => _nome = nome);
    } catch (_) {
      // Sem nome, sem saudação: não há nada a avisar.
    }
  }

  Widget _avatar() {
    final inicial = inicialDoNome(_nome ?? '');
    if (inicial.isEmpty) {
      return const Icon(Icons.account_circle_outlined);
    }
    return CircleAvatar(
      radius: 18,
      backgroundColor: Cores.ouro,
      child: Text(
        inicial,
        style: const TextStyle(
          fontFamily: 'Nunito',
          fontSize: 16,
          fontWeight: FontWeight.w800,
          color: Cores.tinta,
        ),
      ),
    );
  }

  late Future<List<ItemEscala>> _escala = widget.repositorio.minhaEscala();

  // Escalações com uma ação em andamento (os botões ficam bloqueados).
  final _ocupadas = <String>{};

  void _recarregar() {
    final futuro = widget.repositorio.minhaEscala();
    // O erro aparece na própria tela, pelo FutureBuilder. Sem o ignore(), uma
    // falha que chega ANTES de a tela começar a ouvir seria tratada como erro
    // não capturado. O FutureBuilder continua recebendo o erro normalmente.
    futuro.ignore();
    // Bloco, e não "=>": a seta devolveria o Future atribuído, e o
    // setState exige um callback que não devolva Future.
    setState(() {
      _escala = futuro;
    });
  }

  Future<void> _puxarParaAtualizar() async {
    _recarregar();
    try {
      await _escala;
    } on Object catch (_) {
      // O erro aparece na própria tela, pelo FutureBuilder.
    }
  }

  /// Roda uma ação do repositório para uma escalação: bloqueia os botões
  /// enquanto espera, mostra a mensagem se der erro de regra e, só se a ação
  /// deu certo, recarrega a lista. O recarregamento fica FORA do try: uma
  /// falha dele não pode ser mostrada como "falha da ação".
  Future<void> _executar(
    String escalacaoId,
    Future<void> Function() acao,
  ) async {
    setState(() => _ocupadas.add(escalacaoId));
    var deuCerto = false;
    try {
      await acao();
      deuCerto = true;
    } on Object catch (e) {
      if (mounted) {
        // Erros de regra têm mensagem própria; o resto vira um texto genérico.
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(mensagemDoErro(e))));
      }
    } finally {
      if (mounted) setState(() => _ocupadas.remove(escalacaoId));
    }
    if (deuCerto && mounted) _recarregar();
  }

  Future<void> _confirmar(ItemEscala item) => _executar(
    item.escalacaoId,
    () => widget.repositorio.confirmarPresenca(item.escalacaoId),
  );

  Future<void> _pedirTroca(ItemEscala item) async {
    // O pedido aparece para todos os coroinhas: antes, uma confirmação.
    final confirmou = await showDialog<bool>(
      context: context,
      builder: (contexto) => AlertDialog(
        title: const Text('Pedir troca?'),
        content: const Text(
          'Todos os coroinhas poderão ver o pedido e aceitar a sua vaga.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(contexto, false),
            child: const Text('Agora não'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(contexto, true),
            child: const Text('Sim, pedir troca'),
          ),
        ],
      ),
    );
    if (confirmou != true || !mounted) return;

    await _executar(
      item.escalacaoId,
      () => widget.repositorio.abrirTroca(item.escalacaoId),
    );
  }

  Future<void> _sairDaEscala(ItemEscala item) async {
    final confirmou = await showDialog<bool>(
      context: context,
      builder: (contexto) => AlertDialog(
        title: const Text('Sair da escala?'),
        content: const Text(
          'A vaga fica livre para outro coroinha se escalar.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(contexto, false),
            child: const Text('Agora não'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(contexto, true),
            child: const Text('Sim, sair'),
          ),
        ],
      ),
    );
    if (confirmou != true || !mounted) return;

    await _executar(
      item.escalacaoId,
      () => widget.repositorio.sairDaEscala(item.missaId),
    );
  }

  Future<void> _abrirMissasAbertas() async {
    // Entrar numa escala muda a minha escala: ao voltar, ela é recarregada.
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => MissasAbertasPage(repositorio: widget.repositorio),
      ),
    );
    if (mounted) _recarregar();
  }

  // Cancelar o pedido não pede confirmação: se desfaz sozinho (dá para pedir
  // de novo).
  Future<void> _cancelarPedido(ItemEscala item) => _executar(
    item.escalacaoId,
    () => widget.repositorio.cancelarTroca(item.trocaAbertaId!),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 72,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            if (primeiroNome(_nome ?? '').isNotEmpty)
              Text(
                'Paz e bem, ${primeiroNome(_nome!)}',
                style: const TextStyle(
                  fontFamily: 'Nunito',
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: Cores.tinta2,
                ),
              ),
            const Text('Minha escala'),
          ],
        ),
        actions: [
          PopupMenuButton<String>(
            tooltip: 'Conta',
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: _avatar(),
            ),
            onSelected: (_) {
              widget.repositorio.sair();
            },
            itemBuilder: (_) => const [
              PopupMenuItem(value: 'sair', child: Text('Sair')),
            ],
          ),
        ],
      ),
      body: FutureBuilder<List<ItemEscala>>(
        future: _escala,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('Não foi possível carregar a sua escala.'),
                  const SizedBox(height: 12),
                  OutlinedButton(
                    onPressed: _recarregar,
                    child: const Text('Tentar de novo'),
                  ),
                ],
              ),
            );
          }

          final itens = snapshot.requireData;
          if (itens.isEmpty) return _vazio(context);
          return RefreshIndicator(
            onRefresh: _puxarParaAtualizar,
            child: ListView.builder(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
              itemCount: itens.length + 1,
              itemBuilder: (context, i) => i < itens.length
                  ? _cartao(context, itens[i])
                  : Padding(
                      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
                      child: _mensagem(context),
                    ),
            ),
          );
        },
      ),
    );
  }

  /// A mensagem do dia (texto e fonte): aparece na tela vazia e no fim da
  /// lista de missas.
  Widget _mensagem(BuildContext context) {
    final estilos = Theme.of(context).textTheme;
    final mensagem = mensagemDoDia(widget.agora());
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          '“${mensagem.texto}”',
          style: estilos.bodyLarge?.copyWith(
            fontFamily: 'Fraunces',
            fontSize: 18,
            height: 1.45,
            fontStyle: FontStyle.italic,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 8),
        Text(
          '— ${mensagem.fonte}',
          style: estilos.bodySmall,
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  /// Sem missas: a frase de sempre, a mensagem do dia e um caminho para as
  /// missas abertas (em vez de uma tela em branco).
  Widget _vazio(BuildContext context) {
    return EstadoVazio(
      titulo: 'Você não tem missas escaladas.',
      filho: _mensagem(context),
      acao: FilledButton(
        onPressed: _abrirMissasAbertas,
        child: const Text('Ver missas abertas'),
      ),
    );
  }

  Widget _cartao(BuildContext context, ItemEscala item) {
    final estilos = Theme.of(context).textTheme;
    final ocupada = _ocupadas.contains(item.escalacaoId);
    // Mesma regra do banco: a partir de 2h antes (inclusive o instante exato)
    // a confirmação já conta como atrasada.
    final passouDoPrazo = !widget.agora().isBefore(item.limiteParaConfirmar);
    // A missa já começou: o banco não aceita mais pedir troca nem sair.
    final emAndamento = !widget.agora().isBefore(item.inicio);
    final confirmado = item.status == StatusPresenca.confirmado;

    final rodape = <Widget>[
      if (!confirmado) ...[
        Row(
          children: [
            const Icon(Icons.schedule, size: 18, color: Cores.tinta2),
            const SizedBox(width: 6),
            Expanded(
              child: Text(
                passouDoPrazo
                    ? 'O prazo passou, mas você ainda pode confirmar.'
                    : 'Confirme até ${formatarDataMissa(item.limiteParaConfirmar)}',
                style: estilos.bodySmall?.copyWith(color: Cores.tinta2),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        FilledButton(
          onPressed: ocupada ? null : () => _confirmar(item),
          child: const Text('Confirmar presença'),
        ),
      ],
    ];
    if (!emAndamento) {
      if (rodape.isNotEmpty) rodape.add(const SizedBox(height: 8));
      if (item.autoEscalada) {
        rodape.add(
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Text(
              'Você se escalou',
              style: estilos.bodySmall?.copyWith(color: Cores.tinta2),
            ),
          ),
        );
        rodape.add(
          OutlinedButton(
            onPressed: ocupada ? null : () => _sairDaEscala(item),
            child: const Text('Sair da escala'),
          ),
        );
      } else if (item.trocaAberta) {
        rodape.add(
          OutlinedButton(
            onPressed: ocupada ? null : () => _cancelarPedido(item),
            child: const Text('Cancelar pedido de troca'),
          ),
        );
      } else {
        rodape.add(
          OutlinedButton(
            onPressed: ocupada ? null : () => _pedirTroca(item),
            child: const Text('Pedir troca'),
          ),
        );
      }
    }

    return CartaoDeMissa(
      inicio: item.inicio,
      local: item.local,
      etiquetas: [
        EtiquetaDeMissa(item.funcao),
        if (item.trocaAberta)
          const EtiquetaDeMissa(
            'Troca aberta',
            tom: TomDaEtiqueta.troca,
            icone: Icons.swap_horiz,
          ),
        if (confirmado)
          EtiquetaDeMissa(
            item.confirmadoComAtraso ? 'Confirmado (com atraso)' : 'Confirmado',
            tom: TomDaEtiqueta.ok,
            icone: Icons.check,
          ),
        if (emAndamento)
          const EtiquetaDeMissa('Em andamento', tom: TomDaEtiqueta.aviso),
      ],
      rodape: rodape.isEmpty
          ? null
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: rodape,
            ),
    );
  }
}
