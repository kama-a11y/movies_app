
import 'package:dio/dio.dart';
import 'package:movies_app/core/error/exceptions.dart';
import 'package:movies_app/core/network/api_constant.dart';
import 'package:movies_app/core/network/error_message_model.dart';
import 'package:movies_app/movies/data/models/movie_details_model.dart';
import 'package:movies_app/movies/data/models/movie_model.dart';
import 'package:movies_app/movies/data/models/recommendation_model.dart';
import 'package:movies_app/movies/domain/usecases/get_movie_details_usecase.dart';
import 'package:movies_app/movies/domain/usecases/get_recommendation_usecase.dart';

abstract class BaseRemoteDatasource{
Future<List<MovieModel>> getNowPlaying();
Future<List<MovieModel>> getPopular();
Future<List<MovieModel>> getTopRated();
Future<MovieDetailsModel> getMovieDetails(MovieDetailsParameter parameter);
Future<List<RecommendationModel>> getRecommendations(RecommendationParameter parameter);



}

class RemoteDatasource extends BaseRemoteDatasource{

  @override
  Future<List<MovieModel>> getNowPlaying()async{
    final response = await Dio().get(ApiConstant.nowPlayingMoviesPath);
    if (response.statusCode == 200) {
      return List<MovieModel>.from((response.data['results'] as List).map((e) => MovieModel.fromJson(e)));  
    }else{
      throw ServerExceptions(errorMessageModel: ErrorMessageModel.fromJson(response.data));
    }
  }

  @override
  Future<List<MovieModel>> getPopular()async{
    final response = await Dio().get(ApiConstant.popularMoviesPath);
    if (response.statusCode == 200) {
      return List<MovieModel>.from((response.data['results'] as List).map((e) => MovieModel.fromJson(e)));  
    }else{
      throw ServerExceptions(errorMessageModel: ErrorMessageModel.fromJson(response.data));
    }
  }


  @override
  Future<List<MovieModel>> getTopRated()async{
    final response = await Dio().get(ApiConstant.topRatedMoviesPath);
    if (response.statusCode == 200) {
      return List<MovieModel>.from((response.data['results'] as List).map((e) => MovieModel.fromJson(e)));  
    }else{
      throw ServerExceptions(errorMessageModel: ErrorMessageModel.fromJson(response.data));
    }
  }
  
  @override
  Future<MovieDetailsModel> getMovieDetails(MovieDetailsParameter parameter) async{
    final response = await Dio().get(ApiConstant.MovieDetailsPath(parameter.movieId));
    if (response.statusCode == 200) {
      return MovieDetailsModel.fromJson(response.data) ;  
    }else{
      throw ServerExceptions(errorMessageModel: ErrorMessageModel.fromJson(response.data));
    }
  }
  
  @override
  Future<List<RecommendationModel>> getRecommendations(RecommendationParameter parameter) async{
   final response = await Dio().get(ApiConstant.RecommendationPath(parameter.recommendationId));
    if (response.statusCode == 200) {
      return List<RecommendationModel>.from((response.data['results'] as List).map((e) => RecommendationModel.fromJson(e)));  
    }else{
      throw ServerExceptions(errorMessageModel: ErrorMessageModel.fromJson(response.data));
    }}
}