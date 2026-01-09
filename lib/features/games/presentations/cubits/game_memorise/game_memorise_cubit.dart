import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'game_memorise_state.dart';

class GameMemoriseCubit extends Cubit<GameMemoriseState> {
  GameMemoriseCubit() : super(GameMemoriseInitial());

  void showBanner(){}
  void showTimer(){}
  void nextItem(){}
  void prevItem(){}
  void reset(){}
}
