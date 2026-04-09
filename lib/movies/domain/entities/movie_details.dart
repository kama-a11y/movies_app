import 'package:equatable/equatable.dart';
import 'package:movies_app/movies/domain/entities/Genres.dart';

class MovieDetails extends Equatable {
  final int id;
  final String title;
  final String backdropPath;
  final List<Genres> genres;
  final String overview;
  final int runTime;
  final double voteAverage;
  final String releaseDate;

  const MovieDetails({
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
