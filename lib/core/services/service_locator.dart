
import 'package:get_it/get_it.dart';
import 'package:movies_app/movies/data/datasource/remote_datasource.dart';
import 'package:movies_app/movies/data/repository/movie_repository.dart';
import 'package:movies_app/movies/domain/repository/base_movies_repository.dart';
import 'package:movies_app/movies/domain/usecases/get_movie_details_usecase.dart';
import 'package:movies_app/movies/domain/usecases/get_now_playing_movies_usecase.dart';
import 'package:movies_app/movies/domain/usecases/get_popular_movies_usecase.dart';
import 'package:movies_app/movies/domain/usecases/get_recommendation_usecase.dart';
import 'package:movies_app/movies/domain/usecases/get_top_rated_movies_usecase.dart';
import 'package:movies_app/movies/presentation/controller/movie_details_bloc.dart';
import 'package:movies_app/movies/presentation/controller/movies_bloc.dart';
import 'package:movies_app/tvs/data/datasource/tv_remote_datasource.dart';
import 'package:movies_app/tvs/data/repository/tv_repository.dart';
import 'package:movies_app/tvs/domain/repository/base_tvs_repository.dart';
import 'package:movies_app/tvs/domain/usecases/get_now_playing_tvs_usecase.dart';
import 'package:movies_app/tvs/domain/usecases/get_popular_tvs_usecase.dart';
import 'package:movies_app/tvs/domain/usecases/get_top_rated_tvs_usecase.dart';
import 'package:movies_app/tvs/domain/usecases/get_tv_details_usecase.dart';
import 'package:movies_app/tvs/domain/usecases/get_tv_recommendation_usecase.dart';
import 'package:movies_app/tvs/presentation/controller/tv_details_bloc.dart';
import 'package:movies_app/tvs/presentation/controller/tvs_bloc.dart';

final sl = GetIt.instance;

class ServiceLocator {
void init (){

///movieDetailsbloc
sl.registerFactory(()=> MovieDetailsBloc(sl(),sl()));
  ///movieDetails usecase
sl.registerLazySingleton(()=>GetMovieDetailsUsecase(sl()));
  ///recommendation usecase
sl.registerLazySingleton(()=>GetRecommendationUsecase(sl()));

///movies bloc
sl.registerFactory(()=> MoviesBloc(sl(),sl(),sl()));
  ///nowplaying usecase
sl.registerLazySingleton(()=>GetNowPlayingMoviesUsecase(sl()));
///popular usecase
sl.registerLazySingleton(()=>GetPopularMoviesUsecase(sl()));
///toprated usecase
sl.registerLazySingleton(()=>GetTopRatedMoviesUsecase(sl()));
///repository
sl.registerLazySingleton<BaseMoviesRepository>(()=>MovieRepository(baseRemoteDatasource: sl()));
///remote datasource
sl.registerLazySingleton<BaseRemoteDatasource>(()=>RemoteDatasource());

//TV

///tvDetailsbloc
sl.registerFactory(()=> TvDetailsBloc(sl(),sl()));
  ///tvDetails usecase
sl.registerLazySingleton(()=>GetTvDetailsUsecase(sl()));
  ///recommendation usecase
sl.registerLazySingleton(()=>GetTvRecommendationUsecase(sl()));

///tvs bloc
sl.registerFactory(()=> TvsBloc(sl(),sl(),sl()));
  ///nowplaying usecase
sl.registerLazySingleton(()=>GetNowPlayingTvsUsecase(sl()));
///popular usecase
sl.registerLazySingleton(()=>GetPopularTvssUsecase(sl()));
///toprated usecase
sl.registerLazySingleton(()=>GetTopRatedTvsUsecase(sl()));
///repository
sl.registerLazySingleton<BaseTvsRepository>(()=>TvRepository( baseTvRemoteDatasource: sl()));
///remote datasource
sl.registerLazySingleton<BaseTvRemoteDatasource>(()=>TvRemoteDatasource());


}
}