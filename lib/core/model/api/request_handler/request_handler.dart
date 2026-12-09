import 'dart:async';
import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:http/http.dart' as http;
import 'package:lpdv_tv/core/model/api/api_result.dart';
import 'package:lpdv_tv/core/model/error/exception.dart';
import 'package:lpdv_tv/core/model/error/failure.dart';

/// Exécute une requête API et convertit le résultat brut en entité du domaine.
///
/// Centralise le mapping `T -> R` et la traduction des exceptions réseau/API
/// en [Failure], afin que les repositories n'aient plus à répéter ce traitement.
Future<Either<Failure, R>> handlerRequestMapToDomain<T, R>({
  required Future<ApiResult<T>> Function() request,
  required R Function(T data) mapping,
  Future<void> Function(R domain)? onSaveSuccess,
}) async {
  try {
    final response = await request();

    if (response is Success<T>) {
      final domain = mapping(response.data);
      if (onSaveSuccess != null) await onSaveSuccess(domain);
      return Right(domain);
    }

    return _buildServerFailure(response);
  } on TimeoutException {
    return const Left(
      NetworkFailure(
        message: 'Délai dépassé. Veuillez réessayer.',
        code: FailureCode.errorTimeOut,
      ),
    );
  } on SocketException {
    return const Left(
      NetworkFailure(
        message: 'Pas de connexion internet.',
        code: FailureCode.errorInternetFailed,
      ),
    );
  } on http.ClientException {
    return const Left(
      NetworkFailure(
        message: 'Connexion au serveur impossible.',
        code: FailureCode.errorClientException,
      ),
    );
  } on InternalException catch (error) {
    // Erreur renvoyée par le backend : son message prime.
    return Left(
      ServerFailure(message: error.message, code: '${error.statusCode}'),
    );
  } on ServerException {
    return const Left(
      ServerFailure(
        message: 'Une erreur serveur est survenue.',
        code: FailureCode.errorServeur,
      ),
    );
  } on NetWorkException {
    return const Left(
      NetworkFailure(
        message: 'Pas de connexion internet.',
        code: FailureCode.errorInternetFailed,
      ),
    );
  } on NotFoundException {
    return const Left(
      NotFoundFailure(
        message: 'Ressource introuvable.',
        code: FailureCode.errorServeur,
      ),
    );
  } catch (error) {
    return Left(InternalFailure(message: error.toString()));
  }
}

Either<Failure, R> _buildServerFailure<R>(ApiResult<dynamic> response) {
  if (response is Failed<dynamic>) {
    final errors = response.errors;
    return Left(
      ServerFailure(
        message: errors.message ?? '',
        code: errors.message == null
            ? FailureCode.apiErrorUnknown
            : (errors.code ?? ''),
      ),
    );
  }

  return const Left(ServerFailure(code: FailureCode.apiErrorUnknown));
}
