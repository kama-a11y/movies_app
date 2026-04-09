import 'package:equatable/equatable.dart';

class ErrorMessageModel extends Equatable{
  final String message;
  final int statusCode;
  final bool success;

  ErrorMessageModel({
    required this.message,
    required this.statusCode,
    required this.success,
  });

  factory ErrorMessageModel.fromJson(Map<String , dynamic> json){
    return ErrorMessageModel(
      message: json['message'], 
      statusCode: json['status_code'], 
      success: json['success']);
  }
  
  @override
  // TODO: implement props
  List<Object?> get props => [statusCode,message,success];

}
