
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:movies_app/core/error/failur.dart';
import 'package:movies_app/core/usecase/base_usecase.dart';
import 'package:movies_app/tvs/domain/entities/tv_details.dart';
import 'package:movies_app/tvs/domain/repository/base_tvs_repository.dart';

class GetTvDetailsUsecase extends BaseUseCase<TvDetails,TvDetailsParameter>{
  BaseTvsRepository baseTvsRepository;
  GetTvDetailsUsecase(this.baseTvsRepository);

  @override
  Future<Either<Failur, TvDetails>> call(TvDetailsParameter parameter) async{
   return await baseTvsRepository.getTvDetails(parameter);
   }
}

class TvDetailsParameter extends Equatable{
 final int tvId;

  TvDetailsParameter(this.tvId);
  
  @override
  // TODO: implement props
  List<Object?> get props => [tvId];
}