import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'game_result_state.dart';

class GameResultCubit extends Cubit<GameResultState> {
  GameResultCubit() : super(GameResultInitial());

  void saveResult(){}
  void reset(){}
  void countResult(){}
}
