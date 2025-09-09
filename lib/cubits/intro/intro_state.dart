// lib/cubits/intro/intro_state.dart
part of 'intro_cubit.dart';

abstract class IntroState {}

class IntroInitial extends IntroState {}

class IntroLoading extends IntroState {}

class IntroLoaded extends IntroState {
  final Position position;
  IntroLoaded(this.position);
}

class IntroError extends IntroState {
  final String message;
  IntroError(this.message);
}
