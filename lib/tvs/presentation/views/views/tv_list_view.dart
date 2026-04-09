import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movies_app/core/services/service_locator.dart';
import 'package:movies_app/tvs/presentation/components/tv_list_item.dart';
import 'package:movies_app/tvs/presentation/controller/tvs_bloc.dart';
import 'package:movies_app/tvs/presentation/controller/tvs_event.dart';
import 'package:movies_app/tvs/presentation/controller/tvs_state.dart';
import 'package:movies_app/tvs/presentation/views/views/tv_detail_view.dart';

class TvListView extends StatelessWidget {
  const TvListView({super.key, required this.isPopular});
  final bool isPopular;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) =>sl<TvsBloc>()..add(GetPopularTvsEvent())..add(GetTopRatedTvsEvent()),
      child: Scaffold(
        body: CustomScrollView(
                physics: BouncingScrollPhysics(),
                slivers: [
                  SliverAppBar(
                    toolbarHeight: 30,
                    leading:  InkWell(
                onTap: (){
                  Navigator.pop(context);
                },
                child: Icon(Icons.arrow_back_ios,)),  
                  ),
                    
                 
                  /// grid view
                  BlocBuilder<TvsBloc,TvsState>(
                      buildWhen: (previous, current) => isPopular? previous.popularState != current.popularState :previous.topRatedState != current.topRatedState,
                    builder: (BuildContext context, TvsState state) { 
                      return SliverPadding(
                      padding: EdgeInsets.symmetric( vertical: 10),
                      sliver: SliverLayoutBuilder(
                        builder: (context, constraints) {
                          return SliverGrid(
                            delegate: SliverChildBuilderDelegate(
                              childCount: isPopular ? state.popularTvs.length :state.topRatedTvs.length,
                               (context,index) {
                                final tv = isPopular ? state.popularTvs[index]:state.topRatedTvs[index];
                              return GestureDetector(

                                onTap: () {
                                  Navigator.push(context, MaterialPageRoute(builder: (BuildContext context)=>TvDetailView(id: tv.id,)));
                                },
                                child: TvListItem(
                                  backdropPath:tv.backdropPath, 
                                  title:tv.title, 
                                  releaseDate:tv.releaseDate, 
                                  voteAverage: tv.voteAverage, 
                                  overView: tv.overview)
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
