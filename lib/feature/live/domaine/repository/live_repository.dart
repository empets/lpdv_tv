import 'package:dartz/dartz.dart';

import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/feature/live/domaine/entities/live_chat_message.dart';
import 'package:lpdv_tv/feature/live/domaine/entities/live_stream.dart';
import 'package:lpdv_tv/feature/live/domaine/entities/request/live_chat_message_request.dart';

/// Contrat du repository des directs (tag `Directs`).
abstract class LiveRepository {
  /// Liste des directs, filtrée par [status] si fourni (`GET /livestreams`).
  Future<Either<Failure, List<LiveStream>>> getLiveStreams({
    LiveStreamFilter? status,
    String? lang,
  });

  /// Détail d'un direct par id ou slug (`GET /livestreams/{idOrSlug}`).
  Future<Either<Failure, LiveStream>> getLiveStream(
    String idOrSlug, {
    String? lang,
  });

  /// Compteurs de spectateurs par id (`GET /livestreams/viewers`).
  Future<Either<Failure, Map<String, int>>> getViewerCounts(
    List<String> liveIds,
  );

  /// Compteur de spectateurs d'un direct (`GET /livestreams/{id}/viewers`).
  Future<Either<Failure, int>> getViewerCount(String liveId);

  /// Historique du chat d'un direct (`GET /livestreams/{id}/chat`).
  Future<Either<Failure, List<LiveChatMessage>>> getChatMessages(
    String liveId, {
    int? limit,
  });

  /// Envoi d'un message dans le chat (`POST /livestreams/{id}/chat`).
  Future<Either<Failure, Unit>> sendChatMessage(LiveChatMessageRequest request);

  /// Ids des directs avec rappel actif (`GET /livestreams/livestream-reminders`).
  Future<Either<Failure, Set<String>>> getRemindedLiveStreamIds();

  /// Active ou désactive le rappel ; renvoie le nouvel état
  /// (`POST /livestreams/{id}/remind`).
  Future<Either<Failure, bool>> setReminder(String liveId);
}
