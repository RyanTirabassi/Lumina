import 'package:flutter/material.dart';

class NovaEntrada extends StatefulWidget {
  const NovaEntrada({super.key});

  @override
  NovaEntradaState createState() => NovaEntradaState();
}

class NovaEntradaState extends State<NovaEntrada> {
  final TextEditingController _tituloController = TextEditingController();
  final TextEditingController _conteudoController = TextEditingController();

  String _getDataFormatada() {
    final now = DateTime.now();
    const diasSemana = [
      'Segunda',
      'Terça',
      'Quarta',
      'Quinta',
      'Sexta',
      'Sábado',
      'Domingo'
    ];
    const meses = [
      'Janeiro',
      'Fevereiro',
      'Março',
      'Abril',
      'Maio',
      'Junho',
      'Julho',
      'Agosto',
      'Setembro',
      'Outubro',
      'Novembro',
      'Dezembro'
    ];
    final diaSemana = diasSemana[now.weekday - 1];
    final dia = now.day;
    final mes = meses[now.month - 1];
    return '$diaSemana, $dia de $mes';
  }

  void _salvar() {
    // Aqui você pode implementar a lógica de salvar a entrada
    Navigator.of(context).pop({
      'titulo': _tituloController.text,
      'conteudo': _conteudoController.text,
      'data': _getDataFormatada(),
    });
  }

  @override
  void dispose() {
    _tituloController.dispose();
    _conteudoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black.withOpacity(0.5),
      body: SafeArea(
        child: Center(
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 40),
            decoration: BoxDecoration(
              color: const Color(0xFFE8F4F8),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.2),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              children: [
                // Header com ícone e data
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 16,
                  ),
                  decoration: const BoxDecoration(
                    color: Color(0xFFE8F4F8),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(16),
                      topRight: Radius.circular(16),
                    ),
                  ),
                  child: Row(
                    children: [
                      // Ícone de marcador azul
                      const Icon(
                        Icons.bookmark,
                        color: Color(0xFF4A90D9),
                        size: 28,
                      ),
                      const Spacer(),
                      Text(
                        _getDataFormatada(),
                        style: const TextStyle(
                          color: Color(0xFF333333),
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const Spacer(),
                      // Botão fechar
                      GestureDetector(
                        onTap: () => Navigator.of(context).pop(),
                        child: const Icon(
                          Icons.close,
                          color: Color(0xFF888888),
                          size: 22,
                        ),
                      ),
                    ],
                  ),
                ),

                // Divisor
                Container(
                  height: 1,
                  color: const Color(0xFFCCDDEE),
                ),

                // Campo de Título
                Padding(
                  padding: const EdgeInsets.only(
                    top: 16,
                    left: 20,
                    right: 20,
                    bottom: 4,
                  ),
                  child: TextField(
                    controller: _tituloController,
                    style: const TextStyle(
                      color: Color(0xFF222222),
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                    decoration: const InputDecoration(
                      hintText: 'Título',
                      hintStyle: TextStyle(
                        color: Color(0xFF888888),
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                      border: InputBorder.none,
                      isDense: true,
                      contentPadding: EdgeInsets.zero,
                    ),
                  ),
                ),

                // Divisor fino
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 20),
                  height: 1,
                  color: const Color(0xFFBBCCDD),
                ),

                // Campo de conteúdo (expansível)
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(
                      top: 12,
                      left: 20,
                      right: 20,
                      bottom: 12,
                    ),
                    child: TextField(
                      controller: _conteudoController,
                      maxLines: null,
                      expands: true,
                      textAlignVertical: TextAlignVertical.top,
                      style: const TextStyle(
                        color: Color(0xFF444444),
                        fontSize: 15,
                        height: 1.6,
                      ),
                      decoration: const InputDecoration(
                        hintText: 'Comece a escrever...',
                        hintStyle: TextStyle(
                          color: Color(0xFF999999),
                          fontSize: 15,
                        ),
                        border: InputBorder.none,
                        isDense: true,
                        contentPadding: EdgeInsets.zero,
                      ),
                    ),
                  ),
                ),

                // Rodapé com crédito e botão salvar
                Container(
                  padding: const EdgeInsets.only(
                    left: 20,
                    right: 16,
                    top: 12,
                    bottom: 16,
                  ),
                  decoration: const BoxDecoration(
                    color: Color(0xFFE8F4F8),
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(16),
                      bottomRight: Radius.circular(16),
                    ),
                  ),
                  child: Row(
                    children: [
                      const Text(
                        '✦ Diario escrever',
                        style: TextStyle(
                          color: Color(0xFFAA88CC),
                          fontSize: 12,
                        ),
                      ),
                      const Spacer(),
                      // Botão Salvar
                      GestureDetector(
                        onTap: _salvar,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFF4ECDC4),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Text(
                            'Salvar',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}