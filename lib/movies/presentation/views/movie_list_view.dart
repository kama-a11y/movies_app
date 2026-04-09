import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movies_app/core/services/service_locator.dart';
import 'package:movies_app/movies/presentation/components/movie_list_item.dart';
import 'package:movies_app/movies/presentation/controller/movies_bloc.dart';
import 'package:movies_app/movies/presentation/controller/movies_event.dart';
import 'package:movies_app/movies/presentation/controller/movies_state.dart';
import 'package:movies_app/movies/presentation/views/movie_detail_view.dart';

class MovieListView extends StatelessWidget {
  const MovieListView({super.key, required this.isPopular});
  final bool isPopular;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) =>sl<MoviesBloc>()..add(GetPopularMoviesEvent())..add(GetTopRatedMoviesEvent()),
      child: Scaffold(
        body: CustomScrollView(
                physics: BouncingScrollPhysics(),
                slivers: [
                  SliverAppBar(
                    toolbarHeight: 30,
                  //  backgroundColor: const Color.fromARGB(255, 23, 30, 34),
                    leading:  InkWell(
                onTap: (){
                  Navigator.pop(context);
                },
                child: Icon(Icons.arrow_back_ios,)),  
                  ),
                    
                 
                  /// grid view
                  BlocBuilder<MoviesBloc,MoviesState>(
                      buildWhen: (previous, current) => isPopular? previous.popularState != current.popularState :previous.topRatedState != current.topRatedState,
                    builder: (BuildContext context, MoviesState state) { 
                      return SliverPadding(
                      padding: EdgeInsets.symmetric( vertical: 10),
                      sliver: SliverLayoutBuilder(
                        builder: (context, constraints) {
                          return SliverGrid(
                            delegate: SliverChildBuilderDelegate(
                              childCount: isPopular ? state.popularMovies.length :state.topRatedMovies.length,
                               (context,index) {
                                final movie = isPopular ? state.popularMovies[index]:state.topRatedMovies[index];
                              return GestureDetector(

                                onTap: () {
                                  Navigator.push(context, MaterialPageRoute(builder: (BuildContext context)=>MovieDetailView(id: movie.id,)));
                                },
                                child: MovieListItem(
                                  backdropPath:movie.backdropPath, 
                                  title:movie.title, 
                                  releaseDate:movie.releaseDate, 
                                  voteAverage: movie.voteAverage, 
                                  overView: movie.overview)
                              );
                            }),
                            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 1,
                              childAspectRatio: 2,
                              mainAxisSpacing: 12,
                             // crossAxisSpacing: 12,
                            ),
                          );
                        },
                      ),
                    );
                     },
                    
                  ),
                ],
              ),
      ),
    );
  }
}
