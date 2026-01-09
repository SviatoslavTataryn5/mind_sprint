import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'game_data_state.dart';

class GameDataCubit extends Cubit<GameDataState> {
  GameDataCubit() : super(GameDataInitial());

  Map<String, String> getData(){
    return {};
  }
  void setCapacity(int capacity){}
  void setGroup(String group){}
  void setCategory(String category){}
  Map<String, String> refreshData(){
    return {};
  }
  void reset(){}
}
