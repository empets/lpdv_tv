import 'package:dartz/dartz.dart';

import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/feature/home/domaine/entities/respons/content_respons.dart';
import 'package:lpdv_tv/feature/home/domaine/entities/respons/event.dart';

/// Contrat du repository du catalogue home (endpoints publics `GET /contents`).
abstract class HomeRepository {
  /// Liste paginée de contenus publiée, filtrée selon [filter].
  Future<Either<Failure, PageContent>> getCategoriesContents();

  /// Contenus les plus populaires, triés par l'API (`sort=popular`).
  Future<Either<Failure, PageContent>> getPopularContents();

  /// Détail d'un contenu par son id ou slug.
  Future<Either<Failure, Content>> getContent(String idOrSlug);

  /// Événements à venir (`GET /events?scope=upcoming`).
  Future<Either<Failure, List<Event>>> getUpcomingEvents();

  /// Slides de la page d'accueil
  Future<Either<Failure, List<HomeHeroSlide>>> getSlides();

  /// Émissions (`GET /emissions`).
  Future<Either<Failure, List<Emission>>> getEmissions();
}
