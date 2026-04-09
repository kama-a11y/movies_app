
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:movies_app/core/error/failur.dart';
import 'package:movies_app/core/usecase/base_usecase.dart';
import 'package:movies_app/tvs/domain/entities/recommendation.dart';
import 'package:movies_app/tvs/domain/repository/base_tvs_repository.dart';

class GetTvRecommendationUsecase extends BaseUseCase<List<Recommendation>,RecommendationParameter>{
  BaseTvsRepository baseTvsRepository;
  GetTvRecommendationUsecase(this.baseTvsRepository);
  
  @override
  Future<Either<Failur, List<Recommendation>>> call(RecommendationParameter parameter) async{
    return baseTvsRepository.GetTvRecommendation(parameter);
  }
}


class RecommendationParameter extends Equatable{
 final int recommendationId;

  const RecommendationParameter(this.recommendationId);
  
  @override
  List<Object?> get props => [recommendationId];
}