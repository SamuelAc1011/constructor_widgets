import 'package:bloc/bloc.dart';

/// Cubit para manejar el estado de carga del botón
class ButtonLoadingCubit extends Cubit<bool> {
  ButtonLoadingCubit() : super(false);

  Future<void> startLoading() async {
    if (state) return;
    emit(true);
    await Future<void>.delayed(const Duration(seconds: 2));
    emit(false);
  }
}
