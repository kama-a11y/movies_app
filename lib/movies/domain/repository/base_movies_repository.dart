
// ignore_for_file: non_constant_identifier_names

import 'package:dartz/dartz.dart';
import 'package:movies_app/core/error/failur.dart';
import 'package:movies_app/movies/domain/entities/movie.dart';
import 'package:movies_app/movies/domain/entities/movie_details.dart';
import 'package:movies_app/movies/domain/entities/recommendation.dart';
import 'package:movies_app/movies/domain/usecases/get_movie_details_usecase.dart';
import 'package:movies_app/movies/domain/usecases/get_recommendation_usecase.dart';

abstract class BaseMoviesRepository {
  Future<Either<Failur,List<Movie>>> getNowPlaying();

  Future<Either<Failur,List<Movie>>> getPopularMovies();
  
  Future<Either<Failur,List<Movie>>> getTopRatedMovies();
  
  Future<Either<Failur,MovieDetails>> getMovieDetails(MovieDetailsParameter parameter);
  Future<Either<Failur,List<Recommendation>>> GetMovieRecommendation(RecommendationParameter parameter);


}