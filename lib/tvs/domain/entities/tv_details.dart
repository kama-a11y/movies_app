import 'package:equatable/equatable.dart';
import 'package:movies_app/tvs/domain/entities/Genres.dart';

class TvDetails extends Equatable {
  final int id;
  final String title;
  final String backdropPath;
  final List<Genres> genres;
  final String overview;
  final int runTime;
  final double voteAverage;
  final String releaseDate;

  const TvDetails({
    required this.id,
    required this.title,
    required this.backdropPath,
    required this.overview,
    required this.voteAverage,
    required this.releaseDate,
    required this.runTime, required this.genres,
  });
  @override
  List<Object> get props => [
    id,
    title,
    backdropPath,
    genres,
    overview,
    voteAverage,
    releaseDate,
    runTime,
  ];
}
