// lib/screens/Psicologo/Pacientes/MeusPacientesPsicologo.dart — V2

import 'package:flutter/material.dart';
import '../Diary/TelaAgendaPsicologo.dart';
import 'DiariosPsicologo.dart';
import 'ConversasPsicologo.dart';
import 'PerfilPacientePsicologo.dart';
import '../../../chat/chat_screen.dart';

// ─── Constantes ───────────────────────────────────────────────────────────────
const _teal = Color(0xFF4ECDC4);
const _blue = Color(0xFF4E79D1);
const _tabs = ['Cadastrados', 'Diários', 'Conversas'];

PageRouteBuilder _semAnimacao(Widget t) => PageRouteBuilder(
      pageBuilder: (_, __, ___) => t,
      transitionDuration: Duration.zero,
      reverseTransitionDuration: Duration.zero,
    );

// ─── Dados ────────────────────────────────────────────────────────────────────
const _pacientes = [
  {'nome': 'Felipe Emanuel', 'idade': '28 anos', 'desde': 'Jan 2025', 'diarios': '3', 'proxima': 'Hoje, 14:30'},
  {'nome': 'Maria Oliveira',  'idade': '35 anos', 'desde': 'Mar 2025', 'diarios': '1', 'proxima': 'Hoje, 16:00'},
  {'nome': 'Pedro Santos',    'idade': '22 anos', 'desde': 'Fev 2025', 'diarios': '2', 'proxima': 'Amanhã, 10:00'},
  {'nome': 'Carla Mendes',    'idade': '31 anos', 'desde': 'Dez 2024', 'diarios': '5', 'proxima': '23/05, 15:30'},
  {'nome': 'Roberto Almeida', 'idade': '34 anos', 'desde': 'Dez 2024', 'diarios': '5', 'proxima': '29/05, 11:30'},
  {'nome': 'Fernanda Lima',   'idade': '26 anos', 'desde': 'Abr 2025', 'diarios': '0', 'proxima': '30/05, 09:00'},
];

const _roteiros = <String, List<ChatMsg>>{
  'Felipe Emanuel': [
    ChatMsg(tipo: TipoMsg.recebida, texto: 'Bom dia, doutor! Confirmando a sessão de hoje.'),
    ChatMsg(tipo: TipoMsg.enviada,  texto: 'Bom dia, Felipe! Confirmado para as 14:30.'),
    ChatMsg(tipo: TipoMsg.recebida, texto: 'Perfeito! Até logo.'),
  ],
  'Maria Oliveira': [
    ChatMsg(tipo: TipoMsg.recebida, texto: 'Olá, gostaria de confirmar nossa consulta de hoje.'),
    ChatMsg(tipo: TipoMsg.enviada,  texto: 'Olá, Maria! Confirmada para as 16:00.'),
    ChatMsg(tipo: TipoMsg.recebida, texto: 'Ótimo, até mais tarde!'),
  ],
  'Pedro Santos': [
    ChatMsg(tipo: TipoMsg.enviada,  texto: 'Pedro, segue o material sobre técnicas de relaxamento.'),
    ChatMsg(tipo: TipoMsg.recebida, texto: 'Obrigado pelas recomendações, doutor!'),
    ChatMsg(tipo: TipoMsg.enviada,  texto: 'Qualquer dúvida pode me contatar.'),
  ],
  'Carla Mendes': [
    ChatMsg(tipo: TipoMsg.recebida, texto: 'Preciso remarcar nossa consulta da próxima semana.'),
    ChatMsg(tipo: TipoMsg.enviada,  texto: 'Sem problemas, Carla. Qual horário prefere?'),
    ChatMsg(tipo: TipoMsg.recebida, texto: 'Pode ser na quinta de tarde?'),
  ],
  'Roberto Almeida': [
    ChatMsg(tipo: TipoMsg.recebida, texto: 'Doutor, pratiquei os exercícios de respiração hoje.'),
    ChatMsg(tipo: TipoMsg.enviada,  texto: 'Ótimo, Roberto! Como se sentiu depois?'),
    ChatMsg(tipo: TipoMsg.recebida, texto: 'Muito melhor! A ansiedade passou mais rápido.'),
  ],
  'Fernanda Lima': [
    ChatMsg(tipo: TipoMsg.recebida, texto: 'Oi doutor, tenho uma dúvida sobre a medicação.'),
    ChatMsg(tipo: TipoMsg.enviada,  texto: 'Pode perguntar, Fernanda!'),
    ChatMsg(tipo: TipoMsg.recebida, texto: 'Posso tomar com o estômago vazio?'),
    ChatMsg(tipo: TipoMsg.enviada,  texto: 'Prefira tomar após uma refeição leve.'),
  ],
};

// ─── Tela principal ───────────────────────────────────────────────────────────
class MeusPacientesPsicologo extends StatefulWidget {
  const MeusPacientesPsicologo({super.key});
  @override
  State<MeusPacientesPsicologo> createState() => _State();
}

class _State extends State<MeusPacientesPsicologo> {
  final _busca = TextEditingController();
  String _filtro = '';

  @override
  void dispose() { _busca.dispose(); super.dispose(); }

  void _irPara(int i) {
    if (i == 1) Navigator.pushReplacement(context, _semAnimacao(const DiariosPsicologo()));
    if (i == 2) Navigator.pushReplacement(context, _semAnimacao(const ConversasPsicologo()));
  }

  void _abrirChat(Map<String, String> p) => Navigator.push(context, MaterialPageRoute(
    builder: (_) => ChatScreen(
      titulo:    p['nome']!,
      iniciais:  p['nome']!.substring(0, 2).toUpperCase(),
      roteiro:   _roteiros[p['nome']] ?? const [],
      corAvatar: const Color(0xFFBAD0EB),
      corTexto:  const Color(0xFF4E7ACD),
    ),
  ));

  void _abrirPerfil(Map<String, String> p) => Navigator.push(context, MaterialPageRoute(
    builder: (_) => PerfilPacientePsicologo(paciente: p),
  ));

  @override
  Widget build(BuildContext context) {
    final bp     = MediaQuery.paddingOf(context).bottom;
    final top    = MediaQuery.paddingOf(context).top;
    final lista  = _filtro.isEmpty
        ? _pacientes
        : _pacientes.where((p) => p['nome']!.toLowerCase().contains(_filtro.toLowerCase())).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF1F4F8),
      extendBody: true,
      bottomNavigationBar: _PsiBottomNav(
        index: 1,
        onTap: (i) {
          if (i == 0) Navigator.pushNamedAndRemoveUntil(context, '/homePsicologo', (r) => false);
          if (i == 2) { Navigator.push(context, MaterialPageRoute(builder: (_) => const TelaAgendaPsicologo())); return; }
        },
      ),
      body: Column(children: [
        _PsiHeader(top: top),
        _PsiTabs(tabAtivo: 0, onTap: _irPara),
        _CampoBusca(onChanged: (v) => setState(() => _filtro = v)),
        Expanded(
          child: lista.isEmpty
              ? const Center(child: Text('Nenhum paciente encontrado',
                  style: TextStyle(color: Color(0xFF999999))))
              : ListView.separated(
                  padding: EdgeInsets.fromLTRB(16, 4, 16, 100 + bp),
                  itemCount: lista.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (_, i) => _CardPaciente(
                    paciente:    lista[i],
                    onMensagem:  () => _abrirChat(lista[i]),
                    onVerPerfil: () => _abrirPerfil(lista[i]),
                  ),
                ),
        ),
      ]),
    );
  }
}

// ─── Widgets compartilhados ───────────────────────────────────────────────────

class _PsiHeader extends StatelessWidget {
  final double top;
  const _PsiHeader({required this.top});

  @override
  Widget build(BuildContext context) => Container(
        color: _teal,
        padding: EdgeInsets.only(top: top + 16, left: 20, right: 20, bottom: 16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('Meus pacientes',
                style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.w900,
                    shadows: [Shadow(color: Color(0x4D000000), offset: Offset(0, 3), blurRadius: 5)])),
            Container(
              width: 48, height: 48,
              decoration: BoxDecoration(color: const Color(0xFF6E32D8), shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 2)),
              child: ClipOval(child: Image.asset('assets/Avatar.png', fit: BoxFit.cover)),
            ),
          ],
        ),
      );
}

class _PsiTabs extends StatelessWidget {
  final int tabAtivo;
  final void Function(int) onTap;
  const _PsiTabs({required this.tabAtivo, required this.onTap});

  @override
  Widget build(BuildContext context) => Container(
        color: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: Row(
          children: List.generate(_tabs.length, (i) {
            final sel = i == tabAtivo;
            return Expanded(
              child: GestureDetector(
                onTap: () => onTap(i),
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  decoration: BoxDecoration(
                    color: sel ? _blue : Colors.transparent,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Text(_tabs[i],
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: sel ? Colors.white : const Color(0xFF888888),
                        fontWeight: sel ? FontWeight.w700 : FontWeight.w500,
                        fontSize: 14,
                      )),
                ),
              ),
            );
          }),
        ),
      );
}

class _CampoBusca extends StatelessWidget {
  final ValueChanged<String> onChanged;
  final String hint;
  const _CampoBusca({required this.onChanged, this.hint = 'Buscar pacientes...'});

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
        child: Container(
          height: 44,
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(30),
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 8)]),
          child: TextField(
            onChanged: onChanged,
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: const TextStyle(color: Color(0xFF999999), fontSize: 14),
              prefixIcon: const Icon(Icons.search, color: Color(0xFF999999), size: 20),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(vertical: 12),
            ),
          ),
        ),
      );
}

// ─── Card de paciente ─────────────────────────────────────────────────────────
class _CardPaciente extends StatelessWidget {
  final Map<String, String> paciente;
  final VoidCallback onMensagem;
  final VoidCallback onVerPerfil;

  const _CardPaciente({
    required this.paciente,
    required this.onMensagem,
    required this.onVerPerfil,
  });

  Widget _infoIcon(IconData icon, String texto) => Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: const Color(0xFF888888)),
          const SizedBox(width: 4),
          Text(texto, style: const TextStyle(color: Color(0xFF888888), fontSize: 11)),
        ],
      );

  @override
  Widget build(BuildContext context) {
    final p = paciente;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        // Avatar
        Container(
          width: 44, height: 44,
          decoration: const BoxDecoration(color: Color(0xFFBAD0EB), shape: BoxShape.circle),
          child: Center(
            child: Text(p['nome']!.substring(0, 1),
                style: const TextStyle(color: _blue, fontSize: 18, fontWeight: FontWeight.w700)),
          ),
        ),
        const SizedBox(width: 12),

        // Info
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(p['nome']!, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15)),
            const SizedBox(height: 2),
            Text('${p['idade']} · Em tratamento desde ${p['desde']}',
                style: const TextStyle(color: Color(0xFF888888), fontSize: 11)),
            const SizedBox(height: 8),
            Wrap(spacing: 10, runSpacing: 4, children: [
              _infoIcon(Icons.menu_book_rounded,    '${p['diarios']} entradas'),
              _infoIcon(Icons.calendar_month_rounded, 'Próx: ${p['proxima']}'),
            ]),
          ]),
        ),

        // Botões
        Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
          _BotaoPaciente(label: 'Ver perfil', onTap: onVerPerfil),
          const SizedBox(height: 6),
          _BotaoPaciente(label: 'Mensagem',   onTap: onMensagem),
        ]),
      ]),
    );
  }
}

class _BotaoPaciente extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  const _BotaoPaciente({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) => GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(color: const Color(0xFFEBF0FA), borderRadius: BorderRadius.circular(20)),
          child: Text(label,
              style: const TextStyle(color: _blue, fontSize: 11, fontWeight: FontWeight.w700)),
        ),
      );
}

// ─── Bottom Nav ───────────────────────────────────────────────────────────────
class _PsiBottomNav extends StatelessWidget {
  final int index;
  final ValueChanged<int> onTap;
  const _PsiBottomNav({required this.index, required this.onTap});

  static const _items = [
    (Icons.home_outlined,             Icons.home,             ),
    (Icons.people_outlined,           Icons.people,           ),
    (Icons.calendar_month_outlined,   Icons.calendar_month,   ),
  ];

  @override
  Widget build(BuildContext context) {
    final bp = MediaQuery.paddingOf(context).bottom;
    return SizedBox(
      height: 72 + bp,
      child: Stack(children: [
        Positioned.fill(child: Container(color: _teal)),
        Positioned(
          left: 0, right: 0, top: 0, bottom: bp,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: List.generate(_items.length, (i) => GestureDetector(
              onTap: () => onTap(i),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                decoration: BoxDecoration(
                  color: index == i ? const Color(0xFFCFF5F7) : Colors.transparent,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Icon(
                  index == i ? _items[i].$2 : _items[i].$1,
                  color: Colors.black,
                  size: index == i ? 24 : 22,
                ),
              ),
            )),
          ),
        ),
      ]),
    );
  }
}