
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:movies_app/core/error/failur.dart';
import 'package:movies_app/core/usecase/base_usecase.dart';
import 'package:movies_app/movies/domain/entities/movie_details.dart';
import 'package:movies_app/movies/domain/repository/base_movies_repository.dart';

class GetMovieDetailsUsecase extends BaseUseCase<MovieDetails,MovieDetailsParameter>{
  BaseMoviesRepository baseMoviesRepository;
  GetMovieDetailsUsecase(this.baseMoviesRepository);

  @override
  Future<Either<Failur, MovieDetails>> call(MovieDetailsParameter Parameter) async{
   return await baseMoviesRepository.getMovieDetails(Parameter);
   }
}

class MovieDetailsParameter extends Equatable{
 final int movieId;

  MovieDetailsParameter(this.movieId);
  
  @override
  // TODO: implement props
  List<Object?> get props => [movieId];
}