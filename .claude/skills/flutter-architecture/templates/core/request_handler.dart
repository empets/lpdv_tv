import 'dart:async';
import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:http/http.dart' as http;

import '../api_result.dart';
import '../../error/exception.dart';
import '../../error/failure.dart';

/// Execute une requete API et convertit le resultat en entite du domaine.
///
/// Seul point de traduction ApiResult/Exception -> Failure.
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
        message: 'Delai depasse. Veuillez reessayer.',
        code: FailureCode.errorTimeOut,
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
  } on SocketException {
    return const Left(
      NetworkFailure(
        message: 'Pas de connexion internet.',
        code: FailureCode.errorInternetFailed,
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
