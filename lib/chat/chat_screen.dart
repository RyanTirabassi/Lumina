import 'dart:async';
import 'package:flutter/material.dart';

enum TipoMsg { recebida, enviada, card, data }

class ChatMsg {
  final TipoMsg tipo;
  final String? texto;
  final String? autor;
  const ChatMsg({required this.tipo, this.texto, this.autor});
}

class ChatScreen extends StatefulWidget {
  final String titulo, iniciais;
  final List<ChatMsg> roteiro;
  final Color corAvatar, corTexto;
  const ChatScreen({super.key, required this.titulo, required this.iniciais, required this.roteiro, required this.corAvatar, required this.corTexto});
  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final _scroll = ScrollController();
  final _input = TextEditingController();
  final List<ChatMsg> _msgs = [];
  int _idx = 0;
  Timer? _timer;
  bool _digitando = false;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 800), _proxima);
  }

  void _proxima() {
    if (_idx >= widget.roteiro.length) return;
    final msg = widget.roteiro[_idx];
    final recv = msg.tipo == TipoMsg.recebida || msg.tipo == TipoMsg.card;
    if (recv) {
      setState(() => _digitando = true);
      _timer = Timer(const Duration(milliseconds: 900), () {
        setState(() { _digitando = false; _msgs.add(msg); _idx++; });
        _rolar();
        _timer = Timer(const Duration(milliseconds: 1100), _proxima);
      });
    } else {
      setState(() { _msgs.add(msg); _idx++; });
      _rolar();
      _timer = Timer(const Duration(milliseconds: 1100), _proxima);
    }
  }

  void _enviar() {
    final t = _input.text.trim();
    if (t.isEmpty) return;
    setState(() { _msgs.add(ChatMsg(tipo: TipoMsg.enviada, texto: t)); _input.clear(); });
    _rolar();
  }

  void _rolar() => Future.delayed(const Duration(milliseconds: 80), () {
    if (_scroll.hasClients) _scroll.animateTo(_scroll.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300), curve: Curves.easeOut);
  });

  @override
  void dispose() { _timer?.cancel(); _scroll.dispose(); _input.dispose(); super.dispose(); }

  String get _ini => widget.iniciais.length >= 2 ? widget.iniciais.substring(0, 2) : widget.iniciais;

  Widget _avatar(double r) => CircleAvatar(radius: r, backgroundColor: widget.corAvatar,
      child: Text(_ini, style: TextStyle(fontSize: r * 0.6, color: widget.corTexto, fontWeight: FontWeight.bold)));

  Widget _bubble(String text, bool recv, {String? autor}) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      if (autor != null) Padding(
        padding: const EdgeInsets.only(left: 4, bottom: 2),
        child: Text(autor, style: TextStyle(fontSize: 10, color: widget.corTexto, fontWeight: FontWeight.bold)),
      ),
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: recv ? const Color(0xFFE0EBFF) : const Color(0xFFA9FFF8),
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(18), topRight: const Radius.circular(18),
            bottomRight: Radius.circular(recv ? 18 : 4),
            bottomLeft: Radius.circular(recv ? 4 : 18),
          ),
        ),
        child: Text(text, style: const TextStyle(color: Color(0xFF44464F), fontSize: 15)),
      ),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAF8FF),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFAF8FF),
        elevation: 1,
        leading: IconButton(icon: const Icon(Icons.arrow_back, color: Color(0xFF1A1B21)), onPressed: () => Navigator.pop(context)),
        title: Row(children: [
          _avatar(16),
          const SizedBox(width: 8),
          Flexible(child: Text(widget.titulo, style: const TextStyle(color: Color(0xFF1A1B21), fontSize: 15), overflow: TextOverflow.ellipsis)),
        ]),
        actions: const [Icon(Icons.attach_file, color: Color(0xFF1A1B21)), SizedBox(width: 8), Icon(Icons.more_vert, color: Color(0xFF1A1B21)), SizedBox(width: 12)],
      ),
      body: Column(children: [
        Expanded(
          child: ListView.builder(
            controller: _scroll,
            padding: const EdgeInsets.symmetric(vertical: 12),
            itemCount: _msgs.length + (_digitando ? 1 : 0),
            itemBuilder: (context, i) {
              if (_digitando && i == _msgs.length) return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                child: Row(children: [
                  _avatar(14), const SizedBox(width: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                    decoration: const BoxDecoration(color: Color(0xFFE0EBFF),
                      borderRadius: BorderRadius.only(topLeft: Radius.circular(18), topRight: Radius.circular(18), bottomRight: Radius.circular(18), bottomLeft: Radius.circular(4))),
                    child: const Text('...', style: TextStyle(color: Color(0xFFAAAAAA), fontSize: 18, letterSpacing: 4)),
                  ),
                ]),
              );
              final msg = _msgs[i];
              if (msg.tipo == TipoMsg.data) return Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Center(child: Text(msg.texto!, style: const TextStyle(color: Colors.grey, fontSize: 12))),
              );
              if (msg.tipo == TipoMsg.card) return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Container(
                  decoration: BoxDecoration(color: const Color(0xFFA9FFF8), borderRadius: BorderRadius.circular(12)),
                  padding: const EdgeInsets.all(14),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    const Text('Minha semana', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    Container(
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10), border: Border.all(color: Colors.black12)),
                      padding: const EdgeInsets.all(12),
                      child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text('Meu dia hoje', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                        SizedBox(height: 4),
                        Text('Hoje eu acordei 8:40 da manhã, meu humor estava bom, tomei café da manhã e me arrumei para sair...', style: TextStyle(fontSize: 12, color: Color(0xFF333333))),
                        SizedBox(height: 8),
                        Divider(color: Colors.black26),
                        Text('Domingo, 4 de Maio.', style: TextStyle(fontSize: 10, color: Color(0xFF666666))),
                      ]),
                    ),
                  ]),
                ),
              );
              final recv = msg.tipo == TipoMsg.recebida;
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                child: Row(
                  mainAxisAlignment: recv ? MainAxisAlignment.start : MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: recv
                    ? [_avatar(14), const SizedBox(width: 6), Flexible(child: _bubble(msg.texto!, true, autor: msg.autor))]
                    : [Flexible(child: _bubble(msg.texto!, false))],
                ),
              );
            },
          ),
        ),
        Container(
          color: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Row(children: [
            const Icon(Icons.emoji_emotions_outlined, color: Colors.grey, size: 24),
            const SizedBox(width: 6),
            Expanded(
              child: Container(
                decoration: BoxDecoration(color: const Color(0xFFFAF8FF), borderRadius: BorderRadius.circular(28), border: Border.all(color: Colors.grey.shade200)),
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
                child: TextField(controller: _input, textInputAction: TextInputAction.send, onSubmitted: (_) => _enviar(),
                  decoration: const InputDecoration(hintText: 'Mensagem...', hintStyle: TextStyle(color: Colors.grey), border: InputBorder.none, isDense: true)),
              ),
            ),
            const SizedBox(width: 6),
            GestureDetector(onTap: _enviar, child: Container(
              width: 38, height: 38,
              decoration: const BoxDecoration(color: Color(0xFF4ECDC4), shape: BoxShape.circle),
              child: const Icon(Icons.send, color: Colors.white, size: 18),
            )),
          ]),
        ),
      ]),
    );
  }
}