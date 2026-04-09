import 'package:dartz/dartz.dart';
import 'package:movies_app/core/error/failur.dart';
import 'package:movies_app/core/usecase/base_usecase.dart';
import 'package:movies_app/tvs/domain/entities/tv.dart';
import 'package:movies_app/tvs/domain/repository/base_tvs_repository.dart';

class GetTopRatedTvsUsecase extends BaseUseCase<List<Tv>,NoParameter>{
  final BaseTvsRepository baseTvsRepository;

  GetTopRatedTvsUsecase(this.baseTvsRepository);

  Future<Either<Failur,List<Tv>>> call(NoParameter noParameter)async{
    return await baseTvsRepository.getTopRatedTvs();
  }
}