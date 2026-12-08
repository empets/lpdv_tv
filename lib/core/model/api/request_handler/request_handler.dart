// import 'dart:async';
// import 'dart:io';

// import 'package:dartz/dartz.dart';
// import 'package:http/http.dart' as http;
// import 'package:ma_box_orange/core/error/exception.dart';
// import 'package:ma_box_orange/core/error/failure.dart';
// import 'package:ma_box_orange/core/model/api/api_result.dart';
// import 'package:ma_box_orange/core/services/crash/crash_reporter.dart';
// import 'package:ma_box_orange/core/services/global_params.dart';

// /// Gère une requête API avec mapping vers le domaine
// Future<Either<Failure, R>> handlerRequestMapToDomain<T, R>({
//   required Future<ApiResult<T>> Function() request,
//   required R Function(T data) mapping,
//   // required bool hasConnection,
//   Future<void> Function(T data)? onSaveSuccess,
//   Future<R?> Function()? fromCache,
// }) async {
//   try {
//     final response = await request();

//     if (response is Success<T>) {
//       if (onSaveSuccess != null) await onSaveSuccess(response.data);
//       return Right(mapping(response.data));
//     }

//     return _buildServerFailure(response);
//   } on TimeoutException {
//     return const Left(
//       NetworkFailure(
//         message: GlobalParams.ERROR_TIME_OUT,
//         code: FailureCode.errorTimeOut,
//       ),
//     );
//   } on SocketException {
//     if (fromCache != null) {
//       try {
//         final cachedData = await fromCache();
//         if (cachedData != null) return Right(cachedData);
//       } catch (e) {
//         return const Left(
//           CacheFailure('Impossible de charger les données hors ligne.'
//               ' Veuillez réessayer plus tard'),
//         );
//       }
//     }
//     // ignore: inference_failure_on_instance_creation
//     await Future.delayed(const Duration(seconds: 1));
//     return const Left(
//       NetworkFailure(
//         message: GlobalParams.ERROR_INTERNET_FAILED,
//         code: FailureCode.errorInternetFailed,
//       ),
//     );
//   } on ServerException {
//     return const Left(
//       ServerFailure(
//         message: GlobalParams.ERROR_SERVEUR,
//         code: FailureCode.errorServeur,
//       ),
//     );
//   } on InternalException catch (e) {
//     return Left(ServerFailure(message: e.message, code: e.code));
//   } on InvalidFormatException catch (e, stackTrace) {
//     _reportAbnormal(e, stackTrace, 'api_format');
//     return const Left(
//       InvalidFormatFailure(message: 'Invalide format ou erreur de formattage'),
//     );
//   } on NotFoundException {
//     return const Left(
//       NotFoundFailure(
//         message: GlobalParams.ERROR_SERVEUR,
//         code: FailureCode.errorServeur,
//       ),
//     );
//   } on NetWorkException {
//     return const Left(
//       NetworkFailure(
//         message: GlobalParams.ERROR_SERVEUR,
//         code: FailureCode.errorServeur,
//       ),
//     );
//   } catch (e, stackTrace) {
//     return _handleCatchError(e, stackTrace, fromCache);
//   }
// }

// /// Gère une requête API standard
// Future<Either<Failure, T>> handleRequest<T>({
//   required Future<ApiResult<T>> Function() request,
//   // required bool hasConnection,
//   Future<void> Function(T data)? onSuccess,
//   Future<T?> Function()? fromCache,
// }) async {
//   try {
//     final response = await request();

//     if (response is Success<T>) {
//       if (onSuccess != null) await onSuccess(response.data);

//       return Right(response.data);
//     }

//     return _buildServerFailure(response);
//   } on TimeoutException {
//     return const Left(
//       NetworkFailure(
//         message: GlobalParams.ERROR_TIME_OUT,
//         code: FailureCode.errorTimeOut,
//       ),
//     );
//   } on SocketException {
//     if (fromCache != null) {
//       try {
//         final cachedData = await fromCache();
//         if (cachedData != null) return Right(cachedData);
//       } on CacheException {
//         return const Left(CacheFailure());
//       }
//     }
//     // ignore: inference_failure_on_instance_creation
//     await Future.delayed(const Duration(seconds: 1));

//     return const Left(
//       NetworkFailure(
//         message: GlobalParams.ERROR_INTERNET_FAILED,
//         code: FailureCode.errorInternetFailed,
//       ),
//     );
//   } on ServerException {
//     return const Left(
//       ServerFailure(
//         message: GlobalParams.ERROR_SERVEUR,
//         code: FailureCode.errorServeur,
//       ),
//     );
//   } on InternalException catch (e) {
//     return Left(ServerFailure(message: e.message, code: e.code));
//   } on InvalidFormatException catch (e, stackTrace) {
//     _reportAbnormal(e, stackTrace, 'api_format');
//     return const Left(
//       InvalidFormatFailure(message: 'Invalide format ou erreur de formattage'),
//     );
//   } on NotFoundException {
//     return const Left(
//       NotFoundFailure(
//         message: GlobalParams.ERROR_SERVEUR,
//         code: FailureCode.errorServeur,
//       ),
//     );
//   } on NetWorkException {
//     return const Left(
//       NetworkFailure(
//         message: GlobalParams.ERROR_SERVEUR,
//         code: FailureCode.errorServeur,
//       ),
//     );
//   } catch (e, stackTrace) {
//     return _handleCatchError(e, stackTrace, fromCache);
//   }
// }

// Future<Either<Failure, T>> _handleCatchError<T>(
//   Object e,
//   StackTrace stackTrace,
//   Future<T?> Function()? fromCache,
// ) async {
//   if (e is http.ClientException) {
//     return const Left(
//       NetworkFailure(
//         message: GlobalParams.ERROR_CLIENT_EXCEPTION,
//         code: FailureCode.errorClientException,
//       ),
//     );
//   }

//   // Exception que rien n'attendait (dont une erreur du `mapping`) : bug de
//   // l'app, remonté en non fatal avant le repli éventuel sur le cache.
//   _reportAbnormal(e, stackTrace, 'api_unexpected');

//   if (fromCache != null) {
//     try {
//       final cachedData = await fromCache();
//       if (cachedData != null) return Right(cachedData);
//     } on CacheException {
//       return const Left(CacheFailure());
//     }
//   }

//   return Left(InternalFailure(message: e.toString()));
// }

// Either<Failure, R> _buildServerFailure<R>(ApiResult<dynamic> response) {
//   if (response is Failed<dynamic>) {
//     final errors = response.errors;
//     final hasMessage = errors.message != null;
//     return Left(
//       ServerFailure(
//         message: errors.message ?? '',
//         // Le message backend prime ; sans lui on pose FailureCode
//         // .apiErrorUnknown pour que la couche présentation résolve le
//         // texte via AppLocalizations (voir failure_l10n.dart).
//         code: hasMessage ? (errors.code ?? '') : FailureCode.apiErrorUnknown,
//       ),
//     );
//   }
//   return const Left(ServerFailure(code: FailureCode.apiErrorUnknown));
// }

// /// Échec propre à l'app (spec `crash-reporting`) : non fatal avec la pile
// /// d'origine. Les échecs attendus (réseau, timeout, 401/403, 404, 4xx, 5xx,
// /// échec métier) ne passent jamais ici. Ne lève jamais.
// void _reportAbnormal(Object error, StackTrace stackTrace, String reason) {
//   try {
//     unawaited(
//       crashReporter
//           .recordNonFatal(error, stackTrace, reason: reason)
//           .catchError((Object _) {}),
//     );
//   } catch (_) {}
// }
