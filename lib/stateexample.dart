import 'package:untitled1/stethoscope.dart';

abstract class Stateexample {}

class InitialStateExample extends Stateexample{}
class LoadingState extends Stateexample{}
class LoadedState extends Stateexample{
  final List<Stethoscope> listStethoscope;
  LoadedState({required this.listStethoscope});
}

class ErrorState extends Stateexample{
  final String erMessage;
  ErrorState({required this.erMessage});
}