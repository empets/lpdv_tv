import 'package:dartz/dartz.dart';
import 'package:http/http.dart' as http;
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/config/env.dart';
import 'package:lpdv_tv/core/model/api/api_result.dart';
import 'package:lpdv_tv/core/model/api/request_handler/api_request.dart';
import 'package:lpdv_tv/feature/live/data/models/live_chat_message_model.dart';
import 'package:lpdv_tv/feature/live/data/models/live_reminder_response_model.dart';
import 'package:lpdv_tv/feature/live/data/models/live_stream_model.dart';
import 'package:lpdv_tv/feature/live/data/remote_service/live_remote_service.dart';
import 'package:lpdv_tv/feature/live/domaine/entities/live_stream.dart';
import 'package:lpdv_tv/feature/live/domaine/entities/request/live_chat_message_request.dart';

/// Appels HTTP bruts du tag `Directs`.
///
/// Les headers (`Content-Type`, `Accept`, `Authorization`) sont posés par
/// l'intercepteur auth : aucun header n'est déclaré ici.
@LazySingleton(as: LiveRemoteService)
class LiveRemoteServiceImpl implements LiveRemoteService {
  LiveRemoteServiceImpl(this.httpClient);

  final http.Client httpClient;

  String _endpoint(String path, Map<String, String> query) {
    final filtered = Map<String, String>.fromEntries(
      query.entries.where((entry) => entry.value.trim().isNotEmpty),
    );
    if (filtered.isEmpty) return path;
    return '$path?${Uri(queryParameters: filtered).query}';
  }

  @override
  Future<ApiResult<List<LiveStreamModel>>> getLiveStreams({
    LiveStreamFilter? status,
    String? lang,
  }) async {
    return getRequest<List<LiveStreamModel>>(
      client: httpClient,
      baseUrl: AppConfig.baseUrl,
      endpoint: _endpoint('livestreams', {
        'status': status?.name ?? '',
        'lang': lang ?? '',
      }),
      fromJson: _liveStreamsFromJson,
      isPosRequest: false,
    );
  }

  @override
  Future<ApiResult<LiveStreamModel>> getLiveStream(
    String idOrSlug, {
    String? lang,
  }) async {
    return getRequest<LiveStreamModel>(
      client: httpClient,
      baseUrl: AppConfig.baseUrl,
      endpoint: _endpoint('livestreams/${Uri.encodeComponent(idOrSlug)}', {
        'lang': lang ?? '',
      }),
      fromJson: (items) =>
          LiveStreamModel.fromJson(items as Map<String, dynamic>),
      isPosRequest: false,
    );
  }

  @override
  Future<ApiResult<Map<String, int>>> getViewerCounts(
    List<String> liveIds,
  ) async {
    if (liveIds.isEmpty) return Success(const <String, int>{});
    final ids = liveIds.map(Uri.encodeQueryComponent).join(',');
    return getRequest<Map<String, int>>(
      client: httpClient,
      baseUrl: AppConfig.baseUrl,
      endpoint: 'livestreams/viewers?ids=$ids',
      fromJson: _viewerCountsFromJson,
      isPosRequest: false,
    );
  }

  @override
  Future<ApiResult<int>> getViewerCount(String liveId) async {
    return getRequest<int>(
      client: httpClient,
      baseUrl: AppConfig.baseUrl,
      endpoint: 'livestreams/${Uri.encodeComponent(liveId)}/viewers',
      fromJson: _viewerCountFromJson,
      isPosRequest: false,
    );
  }

  @override
  Future<ApiResult<List<LiveChatMessageModel>>> getChatMessages(
    String liveId, {
    int? limit,
  }) async {
    return getRequest<List<LiveChatMessageModel>>(
      client: httpClient,
      baseUrl: AppConfig.baseUrl,
      endpoint: _endpoint('livestreams/${Uri.encodeComponent(liveId)}/chat', {
        'limit': limit == null ? '' : '$limit',
      }),
      fromJson: (items) => _listFromJson(items)
          .map(
            (item) =>
                LiveChatMessageModel.fromJson(item as Map<String, dynamic>),
          )
          .toList(),
      isPosRequest: false,
    );
  }

  @override
  Future<ApiResult<Unit>> sendChatMessage(
    LiveChatMessageRequest request,
  ) async {
    return postRequest<Unit>(
      client: httpClient,
      baseUrl: AppConfig.baseUrl,
      endpoint: 'livestreams/${Uri.encodeComponent(request.liveId)}/chat',
      body: request.toJson(),
      fromJson: (_) => unit,
      ignoreResponseBody: true,
    );
  }

  @override
  Future<ApiResult<Set<String>>> getRemindedLiveStreamIds() async {
    return getRequest<Set<String>>(
      client: httpClient,
      baseUrl: AppConfig.baseUrl,
      endpoint: 'livestreams/livestream-reminders',
      fromJson: _reminderIdsFromJson,
      isPosRequest: false,
    );
  }

  @override
  Future<ApiResult<LiveReminderResponseModel>> setReminder(
    String liveId,
  ) async {
    return postRequest<LiveReminderResponseModel>(
      client: httpClient,
      baseUrl: AppConfig.baseUrl,
      endpoint: 'livestreams/${Uri.encodeComponent(liveId)}/remind',
      body: const <String, dynamic>{},
      fromJson: (items) =>
          LiveReminderResponseModel.fromJson(items as Map<String, dynamic>),
    );
  }

  // Parsers : la forme de certaines réponses n'est pas documentée dans
  // l'OpenAPI ; ils acceptent les formes plausibles sans planter.

  /// Tableau nu ou enveloppe `{ data: [...], meta }`. Corps vide : liste vide.
  static List<dynamic> _listFromJson(dynamic items) {
    if (items is List) return items;
    if (items is Map && items['data'] is List) {
      return items['data'] as List<dynamic>;
    }
    return const <dynamic>[];
  }

  static List<LiveStreamModel> _liveStreamsFromJson(dynamic items) {
    return _listFromJson(items)
        .map((item) => LiveStreamModel.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  static Map<String, int> _viewerCountsFromJson(dynamic items) {
    if (items is! Map) return const <String, int>{};
    return items.map(
      (key, value) => MapEntry(key as String, (value as num).toInt()),
    );
  }

  /// Objet `{ count }` ou `{ viewers }`. Autre forme : erreur de parsing.
  static int _viewerCountFromJson(dynamic items) {
    if (items is Map) {
      final count = items['count'] ?? items['viewers'];
      if (count is num) return count.toInt();
    }
    throw const FormatException('Compteur de spectateurs introuvable');
  }

  /// Ids de direct : objets (`liveId` puis `id`) ou chaînes. Autres : ignorés.
  static Set<String> _reminderIdsFromJson(dynamic items) {
    return _listFromJson(items)
        .map((item) {
          if (item is String) return item;
          if (item is Map) {
            final value = item['liveId'] ?? item['id'];
            return value is String ? value : null;
          }
          return null;
        })
        .whereType<String>()
        .toSet();
  }
}
