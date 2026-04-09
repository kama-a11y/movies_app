import 'package:equatable/equatable.dart';
import 'package:movies_app/core/utils/enums.dart';
import 'package:movies_app/tvs/domain/entities/recommendation.dart';
import 'package:movies_app/tvs/domain/entities/tv_details.dart';

class TvDetailsState extends Equatable {
  final TvDetails? tvDetails;
  final RequestState tvDetailsState;
  final String tvDetailsMessage;
  final List<Recommendation>? tvRecommendations;
  final RequestState tvRecommendationsState;
  final String tvRecommendationsMessage;

  const TvDetailsState({
    this.tvDetails,
    this.tvDetailsState = RequestState.loading,
    this.tvDetailsMessage = '',
    this.tvRecommendations,
    this.tvRecommendationsState = RequestState.loading,
    this.tvRecommendationsMessage = '',
  });

  TvDetailsState copyWith({
    TvDetails? tvDetails,
    RequestState? tvDetailsState,
    String? tvDetailsMessage,
    List<Recommendation>? tvRecommendations,
    RequestState? tvRecommendationsState,
    String? tvRecommendationsMessage,
  }) {
    return TvDetailsState(
      tvDetails: tvDetails ?? this.tvDetails,
      tvDetailsState: tvDetailsState ?? this.tvDetailsState,
      tvDetailsMessage: tvDetailsMessage ?? this.tvDetailsMessage,
      tvRecommendations: tvRecommendations ?? this.tvRecommendations,
      tvRecommendationsState: tvRecommendationsState ?? this.tvRecommendationsState,
      tvRecommendationsMessage: tvRecommendationsMessage ?? this.tvRecommendationsMessage,
    );
  }

  @override
  List<Object?> get props => [
    tvDetails,
    tvDetailsState,
    tvDetailsMessage,
    tvRecommendations,
    tvRecommendationsState,
    tvRecommendationsMessage
  ];
}
