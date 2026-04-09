import 'package:movies_app/tvs/data/models/genres_model.dart';
import 'package:movies_app/tvs/domain/entities/tv_details.dart';

class TvDetailsModel extends TvDetails {
  TvDetailsModel({
    required super.id,
    required super.title,
    required super.backdropPath,
    required super.overview,
    required super.voteAverage,
    required super.releaseDate,
    required super.runTime,
    required super.genres,
  });

  factory TvDetailsModel.fromJson(Map<String, dynamic> json) =>
    TvDetailsModel(
      id: json['id'],
      title: json['name'] ?? '',                    // ← name مش title
      backdropPath: json['backdrop_path'] ?? '/qe0oK0A5ovrlgH39Ga13dxxw9MU.jpg',
      overview: json['overview'] ?? '',
      voteAverage: (json['vote_average'] as num?)?.toDouble() ?? 0.0,
      releaseDate: json['first_air_date'] ?? '',    // ← first_air_date مش release_date
      runTime: json['episode_run_time'] != null && 
               (json['episode_run_time'] as List).isNotEmpty 
               ? json['episode_run_time'][0] 
               : 0,                                 // ← episode_run_time بييجي list في TV
      genres: List<GenresModel>.from(
        json['genres']?.map((e) => GenresModel.fromJson(e)) ?? [],
      ),
    );
}
