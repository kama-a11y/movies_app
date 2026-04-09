import 'package:dartz/dartz.dart';
import 'package:movies_app/core/error/failur.dart';
import 'package:movies_app/core/usecase/base_usecase.dart';
import 'package:movies_app/movies/domain/entities/movie.dart';
import 'package:movies_app/movies/domain/repository/base_movies_repository.dart';

class GetTopRatedMoviesUsecase extends BaseUseCase<List<Movie>,NoParameter>{
  final BaseMoviesRepository baseMoviesRepository;

  GetTopRatedMoviesUsecase(this.baseMoviesRepository);

  Future<Either<Failur,List<Movie>>> call(NoParameter noParameter)async{
    return await baseMoviesRepository.getTopRatedMovies();
  }
}