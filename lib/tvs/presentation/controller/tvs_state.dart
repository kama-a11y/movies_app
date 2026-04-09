import 'package:equatable/equatable.dart';
import 'package:movies_app/core/utils/enums.dart';
import 'package:movies_app/tvs/domain/entities/tv.dart';

class TvsState extends Equatable {
  final List<Tv> nowPlayingTvs;
  final RequestState nowPlayingState;
  final String nowPlayingMessage;
  final List<Tv> popularTvs;
  final RequestState popularState;
  final String popularMessage;
  final List<Tv> topRatedTvs;
  final RequestState topRatedState;
  final String topRatedMessage;

  TvsState({
    this.nowPlayingTvs = const [],
    this.nowPlayingState = RequestState.loading,
    this.nowPlayingMessage = '',
    this.popularTvs = const [],
    this.popularState = RequestState.loading,
    this.popularMessage = '',
    this.topRatedTvs = const [],
    this.topRatedState = RequestState.loading,
    this.topRatedMessage = '',
  });

  TvsState copyWith ({
  List<Tv>? nowPlayingTvs,
  RequestState? nowPlayingState,
  String? nowPlayingMessage,
  List<Tv>? popularTvs,
  RequestState? popularState,
  String? popularMessage,
  List<Tv>? topRatedTvs,
  RequestState? topRatedState,
  String? topRatedMessage,
  }){
    return TvsState(
      nowPlayingTvs: nowPlayingTvs ?? this.nowPlayingTvs,
      nowPlayingState: nowPlayingState ?? this.nowPlayingState,
      nowPlayingMessage: nowPlayingMessage ?? this.nowPlayingMessage,
      popularTvs: popularTvs ?? this.popularTvs,
      popularState: popularState ?? this.popularState,
      popularMessage: popularMessage ?? this.popularMessage,
      topRatedTvs: topRatedTvs ?? this.topRatedTvs,
      topRatedState: topRatedState ?? this.topRatedState,
      topRatedMessage: topRatedMessage ?? this.topRatedMessage,
    );
  }

  @override
  List<Object?> get props => [
    nowPlayingTvs,
    nowPlayingState,
    nowPlayingMessage,
    popularTvs,
    popularState,
    popularMessage,
    topRatedTvs,
    topRatedState,
    topRatedMessage
  ];
}
