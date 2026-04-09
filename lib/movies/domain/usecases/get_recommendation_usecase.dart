
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:movies_app/core/error/failur.dart';
import 'package:movies_app/core/usecase/base_usecase.dart';
import 'package:movies_app/movies/domain/entities/recommendation.dart';
import 'package:movies_app/movies/domain/repository/base_movies_repository.dart';

class GetRecommendationUsecase extends BaseUseCase<List<Recommendation>,RecommendationParameter>{
  BaseMoviesRepository baseMoviesRepository;
  GetRecommendationUsecase(this.baseMoviesRepository);
  
  @override
  Future<Either<Failur, List<Recommendation>>> call(RecommendationParameter parameter) async{
    return baseMoviesRepository.GetMovieRecommendation(parameter);
  }
}


class RecommendationParameter extends Equatable{
 final int recommendationId;

  const RecommendationParameter(this.recommendationId);
  
  @override
  List<Object?> get props => [recommendationId];
}