// lib/screens/TermosDeUso.dart — V6
// Sem card branco | Sem scroll | Cores exatas do Figma
// Recebe email/senha/numero/baseUrl do Cadastro
// Passa tudo para FinalizarPerfil — sem nenhuma chamada à API aqui

import 'package:flutter/material.dart';
import 'FinalizarPerfil.dart';

class TermosDeUso extends StatefulWidget {
  final String email;
  final String senha;
  final String numero;
  final String baseUrl;

  const TermosDeUso({
    super.key,
    required this.email,
    required this.senha,
    required this.numero,
    required this.baseUrl,
  });

  @override
  TermosDeUsoState createState() => TermosDeUsoState();
}

class TermosDeUsoState extends State<TermosDeUso> {
  bool _aceitou = false;

  static const _termos = [
    ('1. Aceitação dos Termos',
     'Ao acessar e utilizar o Lumina, você concorda com os presentes Termos de Uso. Caso não concorde, recomendamos que não utilize a plataforma.'),
    ('2. Objetivo da Plataforma',
     'O Lumina é um software interativo que oferece recursos psicoeducativos, espaço para relatos anônimos, autoavaliação emocional e interação com outros usuários, com o objetivo de promover o bem-estar psicológico.'),
    ('3. Limitação de Responsabilidade',
     'O Lumina não substitui acompanhamento psicológico ou psiquiátrico profissional. As informações disponibilizadas têm caráter educativo e de apoio. Para diagnósticos, tratamentos ou emergências, consulte um profissional da saúde mental.'),
    ('4. Privacidade e Dados Pessoais',
     'Nos preocupamos com a sua privacidade. Os dados fornecidos são armazenados com segurança e não serão compartilhados com terceiros. Relatos e conversas no chat são anônimos e protegidos por criptografia.'),
    ('5. Conduta do Usuário',
     'Ao utilizar o Lumina, o usuário concorda em:\nNão publicar conteúdos ofensivos, discriminatórios ou ilegais;\nUtilizar a plataforma com respeito aos demais usuários;\nNão divulgar informações pessoais de terceiros;\nNão usar o sistema para fins comerciais ou de autopromoção.'),
    ('6. Acesso a Profissionais (quando aplicável)',
     'O Lumina poderá, futuramente, oferecer acesso a profissionais parceiros. A responsabilidade por esse atendimento é exclusiva dos profissionais, e a plataforma funcionará apenas como meio de contato.'),
    ('7. Alterações nos Termos',
     'O Lumina se reserva o direito de alterar estes termos a qualquer momento. Recomendamos que o usuário revise os termos periodicamente.'),
    ('8. Contato',
     'Em caso de dúvidas ou sugestões, entre em contato com a equipe pelo e-mail: felipeemanuelr.c.almeida.com'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: _BarraInferior(
        aceitou: _aceitou,
        onProximo: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => FinalizarPerfil(
              email:   widget.email,
              senha:   widget.senha,
              numero:  widget.numero,
              baseUrl: widget.baseUrl,
            ),
          ),
        ),
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFFB8CEEA), Color(0xFF8AA3C2)],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 35),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 4),

                // ── Logo centralizado ──────────────────────────────────────
                Center(
                  child: Image.network(
                    "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/g1iehVKFu5/st3ywg85_expires_30_days.png",
                    width: 90,
                    height: 90,
                    fit: BoxFit.contain,
                  ),
                ),

                const SizedBox(height: 4),

                // ── Lumina ─────────────────────────────────────────────────
                const Center(
                  child: Text(
                    "Lumina",
                    style: TextStyle(
                      color: Color(0xFF2D3748),
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                const SizedBox(height: 10),

                // ── Termos — direto sobre o fundo, sem card ────────────────
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: _termos.map((t) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            t.$1,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              height: 1.2,
                            ),
                          ),
                          Text(
                            t.$2,
                            style: const TextStyle(
                              color: Colors.black,
                              fontSize: 11,
                              height: 1.25,
                            ),
                          ),
                        ],
                      );
                    }).toList(),
                  ),
                ),

                const SizedBox(height: 10),

                // ── Checkbox ───────────────────────────────────────────────
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(
                      width: 24,
                      height: 24,
                      child: Checkbox(
                        value: _aceitou,
                        onChanged: (v) =>
                            setState(() => _aceitou = v ?? false),
                        activeColor: const Color(0xFF517DCE),
                        side: const BorderSide(color: Colors.white, width: 1.5),
                        shape: const CircleBorder(),
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Expanded(
                      child: Text(
                        "CONCORDO COM OS TERMOS E CONDIÇÕES DE USO",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.2,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ── Barra inferior ────────────────────────────────────────────────────────────
class _BarraInferior extends StatelessWidget {
  final bool aceitou;
  final VoidCallback onProximo;

  const _BarraInferior({required this.aceitou, required this.onProximo});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      height: 79,
      padding: const EdgeInsets.symmetric(horizontal: 29),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: const Text(
              "Anterior",
              style: TextStyle(
                color: Colors.black,
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Row(
            children: [
              Container(
                width: 14, height: 15,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(100),
                  gradient: const LinearGradient(
                    colors: [Color(0xFFB8CEEA), Color(0xFF8AA3C2)],
                  ),
                ),
              ),
              const SizedBox(width: 4),
              Container(
                width: 43, height: 15,
                decoration: BoxDecoration(
                  color: const Color(0xFFA3A3A3),
                  borderRadius: BorderRadius.circular(100),
                ),
              ),
              const SizedBox(width: 4),
              Container(
                width: 14, height: 15,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(100),
                  gradient: const LinearGradient(
                    colors: [Color(0xFFB8CEEA), Color(0xFF8AA3C2)],
                  ),
                ),
              ),
            ],
          ),
          GestureDetector(
            onTap: aceitou ? onProximo : null,
            child: Text(
              "Próximo",
              style: TextStyle(
                color: aceitou ? Colors.black : Colors.grey.shade400,
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}