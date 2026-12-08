import 'dart:convert';

import 'package:http/http.dart' show Client;
import 'package:http_interceptor/http_interceptor.dart';
import 'package:injectable/injectable.dart';

import '../../../../config/env.dart';
import '../../../../core/storage/auth_token_storage.dart';

/// Repository for Laparoledevie TV mobile API auth endpoints.
///
/// Le client est fourni par l'injection : il porte déjà l'intercepteur qui
/// ajoute le jeton. Aucun header `Authorization` n'est posé ici.
@lazySingleton
class AuthRepository {
  final AuthTokenStorage _tokenStorage;
  final Client? _injectedClient;
  Client? _clientInstance;

  Client get client => _injectedClient ?? (_clientInstance ??= Client());

  AuthRepository({AuthTokenStorage? tokenStorage, Client? client})
    : _tokenStorage = tokenStorage ?? AuthTokenStorage(),
      _injectedClient = client;

  Uri _uri(String path) => Uri.parse('${AppConfig.baseUrl}$path');

  Map<String, String> _jsonHeaders() => const {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };

  Future<String?> login({
    required String email,
    required String password,
  }) async {
    final response = await client.post(
      _uri('/auth/login'),
      headers: _jsonHeaders(),
      body: jsonEncode({'email': email, 'password': password}),
    );

    if (response.statusCode != 201) {
      return null;
    }

    final body = jsonDecode(response.body) as Map<String, dynamic>;
    final accessToken = body['accessToken'] as String?;
    final refreshToken = body['refreshToken'] as String?;

    await _tokenStorage.saveTokens(
      accessToken: accessToken,
      refreshToken: refreshToken,
    );

    return accessToken;
  }

  Future<String?> register({
    required String name,
    required String email,
    required String password,
    String? phone,
    String? birthDate,
    String? city,
    String? country,
    String? churchId,
    String? conversionDate,
  }) async {
    final response = await client.post(
      _uri('/auth/register'),
      headers: _jsonHeaders(),
      body: jsonEncode({
        'name': name,
        'email': email,
        'password': password,
        if (phone != null) 'phone': phone,
        if (birthDate != null) 'birthDate': birthDate,
        if (city != null) 'city': city,
        if (country != null) 'country': country,
        if (churchId != null) 'churchId': churchId,
        if (conversionDate != null) 'conversionDate': conversionDate,
      }),
    );

    if (response.statusCode != 201) {
      return null;
    }

    final body = jsonDecode(response.body) as Map<String, dynamic>;
    final accessToken = body['accessToken'] as String?;
    final refreshToken = body['refreshToken'] as String?;

    await _tokenStorage.saveTokens(
      accessToken: accessToken,
      refreshToken: refreshToken,
    );

    return accessToken;
  }

  Future<String?> refresh(String refreshToken) async {
    final response = await client.post(
      _uri('/auth/refresh'),
      headers: _jsonHeaders(),
      body: jsonEncode({'refreshToken': refreshToken}),
    );

    if (response.statusCode != 201) {
      return null;
    }

    final body = jsonDecode(response.body) as Map<String, dynamic>;
    final accessToken = body['accessToken'] as String?;

    await _tokenStorage.saveTokens(
      accessToken: accessToken,
      refreshToken: refreshToken,
    );

    return accessToken;
  }

  Future<void> logout() async {
    await client.post(_uri('/auth/logout'), headers: _jsonHeaders());
    await _tokenStorage.clear();
  }

  Future<void> me(String accessToken) async {
    final response = await client.get(
      _uri('/auth/me'),
      headers: {..._jsonHeaders(), 'Authorization': 'Bearer $accessToken'},
    );

    if (response.statusCode == 200) {
      // User profile loaded.
    }
  }
}
