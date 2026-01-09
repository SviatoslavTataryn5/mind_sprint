import 'package:get_it/get_it.dart';
import 'package:mind_sprint/config/routes/app_router.dart';
import 'package:mind_sprint/features/games/presentations/cubits/game_data/game_data_cubit.dart';
import 'package:mind_sprint/features/games/presentations/cubits/game_memorise/game_memorise_cubit.dart';
import 'package:mind_sprint/features/games/presentations/cubits/game_recall/game_recall_cubit.dart';
import 'package:mind_sprint/features/games/presentations/cubits/game_result/game_result_cubit.dart';
import 'package:mind_sprint/features/games/presentations/cubits/timer/timer_cubit.dart';
import 'package:mind_sprint/features/history/presentation/cubits/history_cubit.dart';
import 'package:mind_sprint/features/home/presentation/cubits/home_cubit.dart';
import 'package:mind_sprint/features/techniques/presentation/cubits/techniques_cubit.dart';
import 'package:mind_sprint/features/user_profile/presentation/cubit/user_profile_cubit.dart';

final sl = GetIt.instance;

Future<void> init() async {
  sl.registerLazySingleton(() => AppRouter());

  sl.registerFactory(() => UserProfileCubit());

  sl.registerFactory(() => HistoryCubit());

  sl.registerFactory(() => TechniquesCubit());

  sl.registerFactory(() => HomeCubit());

  sl.registerFactory(() => TimerCubit());
  sl.registerFactory(() => GameDataCubit());
  sl.registerFactory(() => GameMemoriseCubit());
  sl.registerFactory(() => GameRecallCubit());
  sl.registerFactory(() => GameResultCubit());
}
