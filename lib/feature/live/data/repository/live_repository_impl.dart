import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/core/model/api/request_handler/request_handler.dart';
import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/feature/live/data/models/live_chat_message_model.dart';
import 'package:lpdv_tv/feature/live/data/models/live_stream_model.dart';
import 'package:lpdv_tv/feature/live/data/remote_service/live_remote_service.dart';
import 'package:lpdv_tv/feature/live/domaine/entities/live_chat_message.dart';
import 'package:lpdv_tv/feature/live/domaine/entities/live_stream.dart';
import 'package:lpdv_tv/feature/live/domaine/entities/request/live_chat_message_request.dart';
import 'package:lpdv_tv/feature/live/domaine/repository/live_repository.dart';

@LazySingleton(as: LiveRepository)
class LiveRepositoryImpl implements LiveRepository {
  LiveRepositoryImpl(this._remoteService);

  final LiveRemoteService _remoteService;

  @override
  Future<Either<Failure, List<LiveStream>>> getLiveStreams({
    LiveStreamFilter? status,
    String? lang,
  }) => handlerRequestMapToDomain(
    request: () => _remoteService.getLiveStreams(status: status, lang: lang),
    mapping: (models) => models.map(LiveStreamModel.toDomain).toList(),
  );

  @override
  Future<Either<Failure, LiveStream>> getLiveStream(
    String idOrSlug, {
    String? lang,
  }) => handlerRequestMapToDomain(
    request: () => _remoteService.getLiveStream(idOrSlug, lang: lang),
    mapping: LiveStreamModel.toDomain,
  );

  @override
  Future<Either<Failure, Map<String, int>>> getViewerCounts(
    List<String> liveIds,
  ) => handlerRequestMapToDomain(
    request: () => _remoteService.getViewerCounts(liveIds),
    mapping: (counts) => counts,
  );

  @override
  Future<Either<Failure, int>> getViewerCount(String liveId) =>
      handlerRequestMapToDomain(
        request: () => _remoteService.getViewerCount(liveId),
        mapping: (count) => count,
      );

  @override
  Future<Either<Failure, List<LiveChatMessage>>> getChatMessages(
    String liveId, {
    int? limit,
  }) => handlerRequestMapToDomain(
    request: () => _remoteService.getChatMessages(liveId, limit: limit),
    mapping: (models) => models.map(LiveChatMessageModel.toDomain).toList(),
  );

  @override
  Future<Either<Failure, Unit>> sendChatMessage(
    LiveChatMessageRequest request,
  ) => handlerRequestMapToDomain(
    request: () => _remoteService.sendChatMessage(request),
    mapping: (_) => unit,
  );

  @override
  Future<Either<Failure, Set<String>>> getRemindedLiveStreamIds() =>
      handlerRequestMapToDomain(
        request: () => _remoteService.getRemindedLiveStreamIds(),
        mapping: (ids) => ids,
      );

  @override
  Future<Either<Failure, bool>> setReminder(String liveId) =>
      handlerRequestMapToDomain(
        request: () => _remoteService.setReminder(liveId),
        mapping: (response) => response.reminded,
      );
}
