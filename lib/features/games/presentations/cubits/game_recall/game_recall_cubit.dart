import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'game_recall_state.dart';

class GameRecallCubit extends Cubit<GameRecallState> {
  GameRecallCubit() : super(GameRecallInitial());

  List<bool>compareResults(){
    return [];
  }
  void showCorrectAnswers(){}
  void reset(){}
}
