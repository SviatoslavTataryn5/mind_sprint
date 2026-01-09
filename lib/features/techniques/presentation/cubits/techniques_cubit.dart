import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'techniques_state.dart';

class TechniquesCubit extends Cubit<TechniquesState> {
  TechniquesCubit() : super(TechniquesInitial());

  List<Object> fetchTechniqueCards(){
    return [];
  }
}
