import 'package:movies_app/tvs/domain/entities/tv.dart';

class TvModel extends Tv {
  TvModel({
    required super.id,
    required super.title,
    required super.backdropPath,
    required super.genreIds,
    required super.overview,
    required super.voteAverage,
    required super.releaseDate,
  });

  factory TvModel.fromJson(Map<String, dynamic> json) => TvModel(
  id: json['id'],
  title: json['name'] ?? '',                    // ← name مش title
  backdropPath: json['backdrop_path'] ?? '',    // ← nullable
  genreIds: List<int>.from(json['genre_ids']?.map((e) => e) ?? []),
  overview: json['overview'] ?? '',             // ← nullable
  voteAverage: (json['vote_average'] as num?)?.toDouble() ?? 0.0,
  releaseDate: json['first_air_date'] ?? '',    // ← first_air_date مش release_date
);
}
