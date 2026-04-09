import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movies_app/core/utils/enums.dart';
import 'package:movies_app/movies/domain/usecases/get_movie_details_usecase.dart';
import 'package:movies_app/movies/domain/usecases/get_recommendation_usecase.dart';
import 'package:movies_app/movies/presentation/controller/movie_details_event.dart';
import 'package:movies_app/movies/presentation/controller/movie_details_state.dart';

class MovieDetailsBloc extends Bloc<MovieDetailsEvent, MovieDetailsState> {
  final GetMovieDetailsUsecase getMovieDetailsUsecase;
  final GetRecommendationUsecase getRecommendationUsecase;

  MovieDetailsBloc(this.getMovieDetailsUsecase, this.getRecommendationUsecase) : super(MovieDetailsState()) {
    on<GetMovieDetailsEvent>(_getMovieDetails);
    on<GetMovieRecommendationEvent>(_getRecommendations);

  }

  FutureOr<void> _getMovieDetails(
    GetMovieDetailsEvent event,
    Emitter<MovieDetailsState> emit,
  ) async {
    final result = await getMovieDetailsUsecase(MovieDetailsParameter(event.id));
    result.fold(
      (l) => emit(
        state.copyWith(
          movieDetailsState: RequestState.error,
          movieDetailsMessage: l.message,
        ),
      ),
      (r) => emit(
        state.copyWith(movieDetailsState: RequestState.loaded, movieDetails: r),
      ),
    );
  }

  FutureOr<void> _getRecommendations(GetMovieRecommendationEvent event, Emitter<MovieDetailsState> emit) async{
  final result = await getRecommendationUsecase(RecommendationParameter(event.id));
    result.fold(
      (l) => emit(
        state.copyWith(
          movieRecommendationsState: RequestState.error,
          movieRecommendationsMessage: l.message,
        ),
      ),
      (r) => emit(
        state.copyWith(movieRecommendationsState: RequestState.loaded, movieRecommendations: r),
      ),
    );
  }
}
