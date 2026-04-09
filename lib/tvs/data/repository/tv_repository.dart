
import 'package:dartz/dartz.dart';
import 'package:movies_app/core/error/exceptions.dart';
import 'package:movies_app/core/error/failur.dart';
import 'package:movies_app/tvs/data/datasource/tv_remote_datasource.dart';
import 'package:movies_app/tvs/domain/entities/recommendation.dart';
import 'package:movies_app/tvs/domain/entities/tv.dart';
import 'package:movies_app/tvs/domain/entities/tv_details.dart';
import 'package:movies_app/tvs/domain/repository/base_tvs_repository.dart';
import 'package:movies_app/tvs/domain/usecases/get_tv_recommendation_usecase.dart';
import 'package:movies_app/tvs/domain/usecases/get_tv_details_usecase.dart';

class TvRepository extends BaseTvsRepository{
  final BaseTvRemoteDatasource baseTvRemoteDatasource;

  TvRepository({required this.baseTvRemoteDatasource});
  

  @override
  Future<Either<Failur, List<Recommendation>>> GetTvRecommendation(RecommendationParameter parameter) async{
   final result = await baseTvRemoteDatasource.getRecommendations(parameter);
  try {
    return Right(result);
  }on ServerExceptions  catch (failur) {
    return Left(ServerFailur(failur.errorMessageModel.message));
  }
  }

  @override
  Future<Either<Failur, List<Tv>>> getNowPlayingTvs() async{
   final result = await baseTvRemoteDatasource.getNowPlaying();
  try {
    return Right(result);
  }on ServerExceptions  catch (failur) {
    return Left(ServerFailur(failur.errorMessageModel.message));
  }  }

  @override
  Future<Either<Failur, List<Tv>>> getPopularTvs() async{
  final result = await baseTvRemoteDatasource.getPopular();
  try {
    return Right(result);
  }on ServerExceptions  catch (failur) {
    return Left(ServerFailur(failur.errorMessageModel.message));
  }
  }

  @override
  Future<Either<Failur, List<Tv>>> getTopRatedTvs() async{
    final result = await baseTvRemoteDatasource.getTopRated();
  try {
    return Right(result);
  }on ServerExceptions  catch (failur) {
    return Left(ServerFailur(failur.errorMessageModel.message));
  }
  }

  @override
  Future<Either<Failur, TvDetails>> getTvDetails(TvDetailsParameter parameter) async{
      final result = await baseTvRemoteDatasource.getTvDetails(parameter);
  try {
    return Right(result);
  }on ServerExceptions  catch (failur) {
    return Left(ServerFailur(failur.errorMessageModel.message));
  }
  }
}