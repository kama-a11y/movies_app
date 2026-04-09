import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movies_app/core/usecase/base_usecase.dart';
import 'package:movies_app/core/utils/enums.dart';
import 'package:movies_app/tvs/domain/usecases/get_now_playing_tvs_usecase.dart';
import 'package:movies_app/tvs/domain/usecases/get_popular_tvs_usecase.dart';
import 'package:movies_app/tvs/domain/usecases/get_top_rated_tvs_usecase.dart';
import 'package:movies_app/tvs/presentation/controller/tvs_event.dart';
import 'package:movies_app/tvs/presentation/controller/tvs_state.dart';

class TvsBloc extends Bloc<TvsEvent, TvsState> {
  final GetNowPlayingTvsUsecase getNowPlayingTvsUsecase;
  final GetPopularTvssUsecase getPopularTvsUsecase;
  final GetTopRatedTvsUsecase getTopRatedTvsUsecase;

  TvsBloc(
    this.getNowPlayingTvsUsecase,
    this.getPopularTvsUsecase,
    this.getTopRatedTvsUsecase
  ) : super(TvsState()) {
    //now playing event
    on<GetNowPlayingTvsEvent>(_getNowPlayingTvs);
    //popular event
    on<GetPopularTvsEvent>(_getPopularTvs);
    //top rated event
    on<GetTopRatedTvsEvent>(_getTopRatedTvs);
  }

  FutureOr<void> _getNowPlayingTvs(
    GetNowPlayingTvsEvent event,
    Emitter<TvsState> emit,
  ) async {
    final result = await getNowPlayingTvsUsecase(NoParameter());
    result.fold(
      (l) => emit(
        state.copyWith(
          nowPlayingState: RequestState.error,
          nowPlayingMessage: l.message,
        ),
      ),
      (r) => emit(
        state.copyWith(
          nowPlayingState: RequestState.loaded,
          nowPlayingTvs: r,
        ),
      ),
    );
  }

  FutureOr<void> _getPopularTvs(
    GetPopularTvsEvent event,
    Emitter<TvsState> emit,
  ) async {
    final result = await getPopularTvsUsecase(NoParameter());
    result.fold(
      (l) => emit(
        state.copyWith(
          popularState: RequestState.error,
          popularMessage: l.message,
        ),
      ),
      (r) => emit(
        state.copyWith(popularState: RequestState.loaded, popularTvs: r),
      ),
    );
  }

  FutureOr<void> _getTopRatedTvs(
    GetTopRatedTvsEvent event,
    Emitter<TvsState> emit,
  ) async {
    final result = await getTopRatedTvsUsecase(NoParameter());
    result.fold(
      (l) => emit(
        state.copyWith(
          topRatedState: RequestState.error,
          topRatedMessage: l.message,
        ),
      ),
      (r) => emit(
        state.copyWith(topRatedState: RequestState.loaded, topRatedTvs: r),
      ),
    );
  }
}
