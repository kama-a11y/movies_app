
import 'package:movies_app/movies/domain/entities/recommendation.dart';

class RecommendationModel extends Recommendation{
 const RecommendationModel({ super.backdropPath, required super.id});

 factory RecommendationModel.fromJson(Map<String,dynamic>json) => RecommendationModel(
  backdropPath: json['backdrop_path'] ??'/qe0oK0A5ovrlgH39Ga13dxxw9MU.jpg', 
  id: json['id']
  );

}