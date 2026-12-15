import 'package:dartz/dartz.dart';

import 'package:lpdv_tv/core/model/api/api_result.dart';
import 'package:lpdv_tv/feature/live/data/models/live_chat_message_model.dart';
import 'package:lpdv_tv/feature/live/data/models/live_reminder_response_model.dart';
import 'package:lpdv_tv/feature/live/data/models/live_stream_model.dart';
import 'package:lpdv_tv/feature/live/domaine/entities/live_stream.dart';
import 'package:lpdv_tv/feature/live/domaine/entities/request/live_chat_message_request.dart';

/// Appels HTTP bruts du tag `Directs`.
abstract class LiveRemoteService {
  /// Liste des directs (`GET /livestreams`).
  Future<ApiResult<List<LiveStreamModel>>> getLiveStreams({
    LiveStreamFilter? status,
    String? lang,
  });

  /// Détail d'un direct par id ou slug (`GET /livestreams/{idOrSlug}`).
  Future<ApiResult<LiveStreamModel>> getLiveStream(
    String idOrSlug, {
    String? lang,
  });

  /// Compteurs de spectateurs en un appel (`GET /livestreams/viewers?ids=`).
  Future<ApiResult<Map<String, int>>> getViewerCounts(List<String> liveIds);

  /// Compteur de spectateurs d'un direct (`GET /livestreams/{id}/viewers`).
  Future<ApiResult<int>> getViewerCount(String liveId);

  /// Historique du chat (`GET /livestreams/{id}/chat`).
  Future<ApiResult<List<LiveChatMessageModel>>> getChatMessages(
    String liveId, {
    int? limit,
  });

  /// Envoi d'un message (`POST /livestreams/{id}/chat`).
  Future<ApiResult<Unit>> sendChatMessage(LiveChatMessageRequest request);

  /// Ids des directs pour lesquels un rappel est actif
  /// (`GET /livestreams/livestream-reminders`).
  Future<ApiResult<Set<String>>> getRemindedLiveStreamIds();

  /// Active ou désactive le rappel (`POST /livestreams/{id}/remind`).
  Future<ApiResult<LiveReminderResponseModel>> setReminder(String liveId);
}
