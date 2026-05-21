import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:untitled1/dbsqfliteexample.dart';
import 'package:untitled1/stateexample.dart';
import 'package:untitled1/stethoscope.dart';

class CubitExample extends Cubit<Stateexample> {
  CubitExample() : super(InitialStateExample());
  Future<void> getStethoscopes() async {
    try {
      emit(LoadingState());
      List<Stethoscope> stethoscopesList =
          await DbSqfliteExample.getAllStethoscope();
      emit(LoadedState(listStethoscope: stethoscopesList));
    } catch (er) {
      emit(ErrorState(erMessage: er.toString()));
    }
  }
}
