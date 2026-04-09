
import 'package:dartz/dartz.dart';
import 'package:movies_app/core/error/exceptions.dart';
import 'package:movies_app/core/error/failur.dart';
import 'package:movies_app/movies/data/datasource/remote_datasource.dart';
import 'package:movies_app/movies/domain/entities/movie.dart';
import 'package:movies_app/movies/domain/entities/movie_details.dart';
import 'package:movies_app/movies/domain/entities/recommendation.dart';
import 'package:movies_app/movies/domain/repository/base_movies_repository.dart';
import 'package:movies_app/movies/domain/usecases/get_movie_details_usecase.dart';
import 'package:movies_app/movies/domain/usecases/get_recommendation_usecase.dart';

class MovieRepository extends BaseMoviesRepository{
  final BaseRemoteDatasource baseRemoteDatasource;

  MovieRepository({required this.baseRemoteDatasource});
  @override
  Future<Either<Failur,List<Movie>>> getNowPlaying() async{
  final result = await baseRemoteDatasource.getNowPlaying();
  try {
    return Right(result);
  }on ServerExceptions  catch (failur) {
    return Left(ServerFailur(failur.errorMessageModel.message));
  }
  }

  @override
  Future<Either<Failur,List<Movie>>> getPopularMovies() async{
   final result = await baseRemoteDatasource.getPopular();
  try {
    return Right(result);
  }on ServerExceptions  catch (failur) {
    return Left(ServerFailur(failur.errorMessageModel.message));
  }
    }

  @override
  Future<Either<Failur,List<Movie>>> getTopRatedMovies() async{
   final result = await baseRemoteDatasource.getTopRated();
  try {
    return Right(result);
  }on ServerExceptions  catch (failur) {
    return Left(ServerFailur(failur.errorMessageModel.message));
  }
  }

  @override
  Future<Either<Failur, MovieDetails>> getMovieDetails(MovieDetailsParameter parameter) async{
    final result = await baseRemoteDatasource.getMovieDetails(parameter);
  try {
    return Right(result);
  }on ServerExceptions  catch (failur) {
    return Left(ServerFailur(failur.errorMessageModel.message));
  }
  }

  @override
  Future<Either<Failur, List<Recommendation>>> GetMovieRecommendation(RecommendationParameter parameter) async{
   final result = await baseRemoteDatasource.getRecommendations(parameter);
  try {
    return Right(result);
  }on ServerExceptions  catch (failur) {
    return Left(ServerFailur(failur.errorMessageModel.message));
  }
  }
}