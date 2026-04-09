 import 'package:equatable/equatable.dart';

abstract class Failur extends Equatable {
 final String message;

  Failur(this.message);

  @override
  List<Object> get props => [];
} 

class ServerFailur extends Failur{
  ServerFailur(super.message);
}

class DatabaseFailur extends Failur{
  DatabaseFailur(super.message);
}