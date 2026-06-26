import 'package:bloc/bloc.dart';


part 'home_state.dart';


class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(const HomeState(index: 0));

  void setCurrentIndex(int index) {
    if (state.index != index) {
      emit(HomeState(index: index));
    }
  }
}
