// lib/services/api_service.dart — V3
// verificarEmail: só checa existência (não envia código)
// enviarCodigo: chamado só após usuário escolher canal na RedefinirSenha3

import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String _baseUrl =
      'https://lumina-api-production-26c8.up.railway.app';

  static const Map<String, String> _headers = {
    'Content-Type': 'application/json',
  };

  // ── Passo 1: Verifica se o email existe no MongoDB (SEM enviar código) ────
  // Endpoint: POST /api/auth/verificar-email
  // Retorna { sucesso, mensagem, temNumero }
  static Future<Map<String, dynamic>> verificarEmail(String email) async {
    final response = await http.post(
      Uri.parse('$_baseUrl/api/auth/verificar-email'),
      headers: _headers,
      body: jsonEncode({'email': email.trim().toLowerCase()}),
    );
    return jsonDecode(response.body);
  }

  // ── Passo 2: Envia código OTP após usuário escolher canal ─────────────────
  // Endpoint: POST /api/auth/enviar-codigo
  // Retorna { sucesso, mensagem }
  static Future<Map<String, dynamic>> enviarCodigo(
    String email,
    String metodo,
  ) async {
    final response = await http.post(
      Uri.parse('$_baseUrl/api/auth/enviar-codigo'),
      headers: _headers,
      body: jsonEncode({'email': email.trim().toLowerCase(), 'metodo': metodo}),
    );
    return jsonDecode(response.body);
  }

  // ── Passo 3: Verifica código OTP digitado ────────────────────────────────
  // Endpoint: POST /api/auth/verificar-codigo
  // Retorna { sucesso, mensagem, token }
  static Future<Map<String, dynamic>> verificarCodigo(
    String email,
    String codigo,
    String metodo,
  ) async {
    final response = await http.post(
      Uri.parse('$_baseUrl/api/auth/verificar-codigo'),
      headers: _headers,
      body: jsonEncode({
        'email': email.trim().toLowerCase(),
        'codigo': codigo,
        'metodo': metodo,
      }),
    );
    return jsonDecode(response.body);
  }
}
