
// ignore_for_file: non_constant_identifier_names

import 'package:dartz/dartz.dart';
import 'package:movies_app/core/error/failur.dart';
import 'package:movies_app/tvs/domain/entities/recommendation.dart';
import 'package:movies_app/tvs/domain/entities/tv.dart';
import 'package:movies_app/tvs/domain/entities/tv_details.dart';
import 'package:movies_app/tvs/domain/usecases/get_tv_recommendation_usecase.dart';
import 'package:movies_app/tvs/domain/usecases/get_tv_details_usecase.dart';

abstract class BaseTvsRepository {
  Future<Either<Failur,List<Tv>>> getNowPlayingTvs();

  Future<Either<Failur,List<Tv>>> getPopularTvs();
  
  Future<Either<Failur,List<Tv>>> getTopRatedTvs();
  
  Future<Either<Failur,TvDetails>> getTvDetails(TvDetailsParameter parameter);
  Future<Either<Failur,List<Recommendation>>> GetTvRecommendation(RecommendationParameter parameter);


}