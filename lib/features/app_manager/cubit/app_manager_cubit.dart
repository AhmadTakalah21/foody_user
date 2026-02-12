import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:meta/meta.dart';

part 'app_manager_state.dart';

@singleton
class AppManagerCubit extends Cubit<AppManagerState> {
  AppManagerCubit() : super(AppManagerInitial());

  void emitUnauthorizedState() {
    emit(UnauthorizedState());
  }

  void emitLanuageChangedState() {
    emit(LanguageChanged());
  }
}
