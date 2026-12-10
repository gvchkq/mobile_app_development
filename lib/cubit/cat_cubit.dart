import 'package:flutter_bloc/flutter_bloc.dart';
import 'cat_state.dart';
import '../requests/api.dart';

class CatCubit extends Cubit<CatState>{
  final CatApi api;

  CatCubit(this.api) : super(CatLoading());

  Future<void> loadCats() async{
    emit(CatLoading());

    try{
      final cats = await api.getCats();
      emit(CatLoaded(cats));
    } catch (e) {
      print('ОШИБКА ЗАГРУЗКИ: $e');
      emit(CatError('Не удалось загрузить фотографии'));
    }
  }
}