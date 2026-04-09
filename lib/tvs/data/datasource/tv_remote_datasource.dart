
import 'package:dio/dio.dart';
import 'package:movies_app/core/error/exceptions.dart';
import 'package:movies_app/core/network/api_constant.dart';
import 'package:movies_app/core/network/error_message_model.dart';
import 'package:movies_app/tvs/data/models/recommendation_model.dart';
import 'package:movies_app/tvs/data/models/tv_details_model.dart';
import 'package:movies_app/tvs/data/models/tv_model.dart';
import 'package:movies_app/tvs/domain/usecases/get_tv_recommendation_usecase.dart';
import 'package:movies_app/tvs/domain/usecases/get_tv_details_usecase.dart';

abstract class BaseTvRemoteDatasource{
Future<List<TvModel>> getNowPlaying();
Future<List<TvModel>> getPopular();
Future<List<TvModel>> getTopRated();
Future<TvDetailsModel> getTvDetails(TvDetailsParameter parameter);
Future<List<RecommendationModel>> getRecommendations(RecommendationParameter parameter);
}

class TvRemoteDatasource extends BaseTvRemoteDatasource{

  @override
  Future<List<TvModel>> getNowPlaying()async{
    final response = await Dio().get(ApiConstant.nowPlayingTvsPath);
    if (response.statusCode == 200) {
      return List<TvModel>.from((response.data['results'] as List).map((e) => TvModel.fromJson(e)));  
    }else{
      throw ServerExceptions(errorMessageModel: ErrorMessageModel.fromJson(response.data));
    }
  }

  @override
  Future<List<TvModel>> getPopular()async{
    final response = await Dio().get(ApiConstant.popularTvsPath);
    if (response.statusCode == 200) {
      return List<TvModel>.from((response.data['results'] as List).map((e) => TvModel.fromJson(e)));  
    }else{
      throw ServerExceptions(errorMessageModel: ErrorMessageModel.fromJson(response.data));
    }
  }


  @override
  Future<List<TvModel>> getTopRated()async{
    final response = await Dio().get(ApiConstant.topRatedTvsPath);
    if (response.statusCode == 200) {
      return List<TvModel>.from((response.data['results'] as List).map((e) => TvModel.fromJson(e)));  
    }else{
      throw ServerExceptions(errorMessageModel: ErrorMessageModel.fromJson(response.data));
    }
  }
  
  @override
  Future<TvDetailsModel> getTvDetails(TvDetailsParameter parameter) async{
    final response = await Dio().get(ApiConstant.TvDetailsPath(parameter.tvId));
    if (response.statusCode == 200) {
      return TvDetailsModel.fromJson(response.data) ;  
    }else{
      throw ServerExceptions(errorMessageModel: ErrorMessageModel.fromJson(response.data));
    }
  }
  
  @override
  Future<List<RecommendationModel>> getRecommendations(RecommendationParameter parameter) async{
   final response = await Dio().get(ApiConstant.RecommendationTvPath(parameter.recommendationId));
    if (response.statusCode == 200) {
      return List<RecommendationModel>.from((response.data['results'] as List).map((e) => RecommendationModel.fromJson(e)));  
    }else{
      throw ServerExceptions(errorMessageModel: ErrorMessageModel.fromJson(response.data));
    }}
}