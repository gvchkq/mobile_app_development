import '../models/cat_image.dart';

abstract class CatState {}

class CatLoading extends CatState{}

class CatLoaded extends CatState{
  final List<CatImage> cats;

  CatLoaded(this.cats);
}

class CatError extends CatState{
  final String message;

  CatError(this.message);
}