import 'package:animate_do/animate_do.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movies_app/core/network/api_constant.dart';
import 'package:movies_app/core/utils/enums.dart';
import 'package:movies_app/tvs/presentation/controller/tvs_bloc.dart';
import 'package:movies_app/tvs/presentation/controller/tvs_state.dart';
import 'package:movies_app/tvs/presentation/views/views/tv_detail_view.dart';
import 'package:shimmer/shimmer.dart';

class TopRatedTvComponent extends StatelessWidget {
  const TopRatedTvComponent({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TvsBloc,TvsState>(
      buildWhen: (previous, current) => previous.topRatedState != current.topRatedState,
      builder: (context,state){
       switch(state.topRatedState){
        case RequestState.loading:
       return Center(child: CircularProgressIndicator(color: Colors.blueGrey,));
        case RequestState.loaded:
          return FadeIn(
              duration: const Duration(milliseconds: 500),
              child: SizedBox(
                height: 170.0,
                child: ListView.builder(
                  shrinkWrap: true,
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  itemCount: state.topRatedTvs.length,
                  itemBuilder: (context, index) {
                    final movie = state.topRatedTvs[index];
                    return Container(
                      padding: const EdgeInsets.only(right: 8.0),
                      child: InkWell(
                        onTap: () {
                          Navigator.push(context, MaterialPageRoute(builder: (BuildContext context)=>TvDetailView(id: movie.id,)));
                        },
                        child: ClipRRect(
                          borderRadius:
                              const BorderRadius.all(Radius.circular(8.0)),
                          child: CachedNetworkImage(
                            width: 120.0,
                            fit: BoxFit.cover,
                            imageUrl: ApiConstant.imageUrl(movie.backdropPath),
                            placeholder: (context, url) => Shimmer.fromColors(
                              baseColor: Colors.grey[850]!,
                              highlightColor: Colors.grey[800]!,
                              child: Container(
                                height: 170.0,
                                width: 120.0,
                                decoration: BoxDecoration(
                                  color: Colors.black,
                                  borderRadius: BorderRadius.circular(8.0),
                                ),
                              ),
                            ),
                            errorWidget: (context, url, error) =>
                                const Icon(Icons.error),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            );
        case RequestState.error:
          return SizedBox(
            child: Center(
              child: Text(state.topRatedMessage),
            ),
          );
      }
    });
  }
}


