import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movies_app/core/utils/enums.dart';
import 'package:movies_app/tvs/domain/usecases/get_tv_recommendation_usecase.dart';
import 'package:movies_app/tvs/domain/usecases/get_tv_details_usecase.dart';
import 'package:movies_app/tvs/presentation/controller/tv_details_event.dart';
import 'package:movies_app/tvs/presentation/controller/tv_details_state.dart';

class TvDetailsBloc extends Bloc<TvDetailsEvent, TvDetailsState> {
  final GetTvDetailsUsecase getTvDetailsUsecase;
  final GetTvRecommendationUsecase getRecommendationUsecase;

  TvDetailsBloc(this.getTvDetailsUsecase, this.getRecommendationUsecase)
    : super(TvDetailsState()) {
    on<GetTvDetailsEvent>(_getTvDetails);
    on<GetTvRecommendationEvent>(_getRecommendations);
  }

  FutureOr<void> _getTvDetails(
    GetTvDetailsEvent event,
    Emitter<TvDetailsState> emit,
  ) async {
    final result = await getTvDetailsUsecase(TvDetailsParameter(event.id));
    result.fold(
      (l) => emit(
        state.copyWith(
          tvDetailsState: RequestState.error,
          tvDetailsMessage: l.message,
        ),
      ),
      (r) => emit(
        state.copyWith(tvDetailsState: RequestState.loaded, tvDetails: r),
      ),
    );
  }

  FutureOr<void> _getRecommendations(
    GetTvRecommendationEvent event,
    Emitter<TvDetailsState> emit,
  ) async {
    final result = await getRecommendationUsecase(
      RecommendationParameter(event.id),
    );
    result.fold(
      (l) => emit(
        state.copyWith(
          tvRecommendationsState: RequestState.error,
          tvRecommendationsMessage: l.message,
        ),
      ),
      (r) => emit(
        state.copyWith(
          tvRecommendationsState: RequestState.loaded,
          tvRecommendations: r,
        ),
      ),
    );
  }
}
