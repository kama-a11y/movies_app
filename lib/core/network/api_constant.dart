
class ApiConstant {
  //'https://api.themoviedb.org/3/movie/now_playing?api_key=c3435cfe40aeb079689227d82bf921d3'
  static const String baseUrl ="https://api.themoviedb.org/3/";
  static const String apiKey ="c3435cfe40aeb079689227d82bf921d3";
  static const String nowPlayingMoviesPath ="${baseUrl}movie/now_playing?api_key=${apiKey}";
  static const String popularMoviesPath ="${baseUrl}movie/popular?api_key=${apiKey}";
  static const String topRatedMoviesPath ="${baseUrl}movie/top_rated?api_key=${apiKey}";
  static const String baseUrlImage ="https://image.tmdb.org/t/p/w500";
  static  String imageUrl(String path) =>"$baseUrlImage$path";
  static  String MovieDetailsPath(int id) =>"${baseUrl}movie/${id}?api_key=${apiKey}";
  static  String RecommendationPath(int id) =>"${baseUrl}movie/${id}/recommendations?api_key=${apiKey}";
 
  static const String nowPlayingTvsPath ="${baseUrl}tv/airing_today?api_key=${apiKey}";
  static const String popularTvsPath ="${baseUrl}tv/popular?api_key=${apiKey}";
  static const String topRatedTvsPath ="${baseUrl}tv/top_rated?api_key=${apiKey}";
  static  String TvDetailsPath(int id) =>"${baseUrl}tv/${id}?api_key=${apiKey}";
  static  String RecommendationTvPath(int id) =>"${baseUrl}tv/${id}/recommendations?api_key=${apiKey}";
  


}