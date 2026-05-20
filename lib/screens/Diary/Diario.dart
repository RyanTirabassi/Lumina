// lib/screens/Diary/Diario.dart — V2 (reescrito limpo)
import 'package:flutter/material.dart';
import 'NovaEntrada.dart';

const _teal = Color(0xFF4ECDC4);

class Diario extends StatefulWidget {
  const Diario({super.key});
  @override
  DiarioState createState() => DiarioState();
}

class DiarioState extends State<Diario> {
  final List<Map<String, String>> _entradas = [
    {'titulo': 'Meu dia hoje', 'preview': 'Hoje eu acordei 8:40 da manhã, meu humor estava bom, tomei café da manhã e me arrumei para sair...', 'data': 'Domingo, 6 de Maio'},
    {'titulo': 'Dia 1', 'preview': 'Minha primeira entrada', 'data': 'Abr 1, 2025'},
    {'titulo': 'Dia 2', 'preview': 'Aprendendo a fazer meu diário', 'data': 'Abr 2, 2025'},
    {'titulo': 'Dia 3', 'preview': 'Reflexos de vida', 'data': 'Abr 3, 2025'},
  ];

  void _abrirNovaEntrada() async {
    final resultado = await Navigator.of(context).push<Map<String, String>>(
      PageRouteBuilder(
        opaque: false,
        barrierDismissible: true,
        barrierColor: Colors.black54,
        pageBuilder: (_, animation, __) =>
            FadeTransition(opacity: animation, child: const NovaEntrada()),
      ),
    );
    if (resultado != null && resultado['titulo'] != null) {
      setState(() => _entradas.insert(0, {
        'titulo': resultado['titulo']!,
        'preview': resultado['conteudo'] ?? '',
        'data': resultado['data'] ?? '',
      }));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FC),
      body: Stack(children: [
        CustomScrollView(slivers: [
          // ── Header teal ──────────────────────────────────────────────────
          SliverAppBar(
            pinned: true,
            backgroundColor: _teal,
            leading: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(
                margin: const EdgeInsets.all(8),
                decoration: const BoxDecoration(
                  color: Colors.white24,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.arrow_back_ios_new_rounded,
                    color: Colors.white, size: 16),
              ),
            ),
            title: const Text('Diário',
                style: TextStyle(
                    color: Color(0xFFF7F9FC),
                    fontSize: 28,
                    fontWeight: FontWeight.bold)),
            centerTitle: true,
          ),

          // ── Banner perfil (branco, GIF completo) ──────────────────────────
          SliverToBoxAdapter(child: _ProfileBanner()),

          // ── Tabs ─────────────────────────────────────────────────────────
          SliverToBoxAdapter(child: _TabRow()),

          // ── Minha semana ─────────────────────────────────────────────────
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 8),
              child: const Text('Minha semana',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            ),
          ),
          SliverToBoxAdapter(
            child: _entradas.isNotEmpty
                ? _SemanaCard(entrada: _entradas.first)
                : const SizedBox(),
          ),

          // ── Entradas Recentes ─────────────────────────────────────────────
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 20, 24, 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Entradas Recentes',
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  Text('Ver Tudo >',
                      style: TextStyle(fontSize: 12, color: _teal)),
                ],
              ),
            ),
          ),
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (_, i) => _EntradaItem(entrada: _entradas[i]),
              childCount: _entradas.length,
            ),
          ),

          // ── Status de Escrita ─────────────────────────────────────────────
          SliverToBoxAdapter(child: _StatusEscrita(total: _entradas.length)),

          const SliverToBoxAdapter(child: SizedBox(height: 100)),
        ]),

        // ── FAB "+" ───────────────────────────────────────────────────────
        Positioned(
          bottom: 28,
          left: 0,
          right: 0,
          child: Center(
            child: GestureDetector(
              onTap: _abrirNovaEntrada,
              child: Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: _teal,
                  shape: BoxShape.circle,
                  boxShadow: const [
                    BoxShadow(color: Colors.black26, blurRadius: 8, offset: Offset(0, 4))
                  ],
                ),
                child: const Icon(Icons.add, color: Colors.white, size: 30),
              ),
            ),
          ),
        ),
      ]),
    );
  }
}

// ── Banner de perfil ──────────────────────────────────────────────────────────
class _ProfileBanner extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      height: 260,
      child: Stack(
        children: [
          // GIF maior ocupando toda a altura
          Positioned.fill(
            child: Image.asset(
              'assets/gif/Woman-Gif.gif',
              fit: BoxFit.cover,
              alignment: Alignment.centerRight,
            ),
          ),
          // Perfil no topo esquerdo
          Positioned(
            left: 16,
            top: 20,
            child: Row(children: [
              CircleAvatar(
                radius: 40,
                backgroundImage: const NetworkImage(
                    'https://storage.googleapis.com/tagjs-prod.appspot.com/v1/nrnL6XeHJA/hi84z4df_expires_30_days.png'),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: const [
                  Text('Felipe Emanuel',
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  Text('Membro há 1 ano', style: TextStyle(fontSize: 12)),
                ],
              ),
            ]),
          ),
        ],
      ),
    );
  }
}

// ── Tabs: Entradas / Estatísticas / Calendário ────────────────────────────────
class _TabRow extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final tabs = [
      {'icon': Icons.book_outlined, 'label': 'Entradas'},
      {'icon': Icons.bar_chart_rounded, 'label': 'Estatísticas'},
      {'icon': Icons.calendar_today_outlined, 'label': 'Calendário'},
    ];
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: tabs.map((t) => _TabItem(
          icon: t['icon'] as IconData,
          label: t['label'] as String,
        )).toList(),
      ),
    );
  }
}

class _TabItem extends StatelessWidget {
  final IconData icon;
  final String label;
  const _TabItem({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black12),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Icon(icon, color: _teal, size: 32),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(fontSize: 13)),
      ]),
    );
  }
}

// ── Card "Minha semana" ───────────────────────────────────────────────────────
class _SemanaCard extends StatelessWidget {
  final Map<String, String> entrada;
  const _SemanaCard({required this.entrada});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.black12),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 4))
        ],
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(entrada['titulo'] ?? '',
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
        const SizedBox(height: 6),
        Text(entrada['preview'] ?? '',
            style: const TextStyle(fontSize: 13, color: Colors.black87)),
        const Divider(height: 20),
        Text(entrada['data'] ?? '',
            style: const TextStyle(fontSize: 11, color: Colors.black54)),
      ]),
    );
  }
}

// ── Item de entrada recente ───────────────────────────────────────────────────
class _EntradaItem extends StatelessWidget {
  final Map<String, String> entrada;
  const _EntradaItem({required this.entrada});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 4),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.black12),
      ),
      child: Row(children: [
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(entrada['titulo'] ?? '',
                style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
            const SizedBox(height: 2),
            Text(entrada['preview'] ?? '',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 12, color: Colors.black54)),
          ]),
        ),
        Text(entrada['data'] ?? '',
            style: const TextStyle(fontSize: 11, color: Colors.black45)),
      ]),
    );
  }
}

// ── Status de Escrita ─────────────────────────────────────────────────────────
class _StatusEscrita extends StatelessWidget {
  final int total;
  const _StatusEscrita({required this.total});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(24, 20, 24, 0),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.black12),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('Status de Escrita',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
          _StatItem(value: '$total', label: 'Entradas\nEsse Ano'),
          _StatItem(value: '802', label: 'Palavras\nEscritas'),
          _StatItem(value: '5', label: 'Dias\nEscrevendo'),
        ]),
      ]),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String value;
  final String label;
  const _StatItem({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      Text(value,
          style: const TextStyle(
              fontSize: 22, fontWeight: FontWeight.bold, color: _teal)),
      const SizedBox(height: 4),
      Text(label,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 11, color: Colors.black54)),
    ]);
  }
}