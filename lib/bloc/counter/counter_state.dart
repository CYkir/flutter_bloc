part of 'counter_bloc.dart';

@immutable
sealed class CounterState {
  final int counterValue;

  const CounterState({required this.counterValue});
}

final class CounterInitial extends CounterState {
  // CounterInitial({required super.counterValue});
  const CounterInitial() : super(counterValue: 0);

}

final class CounterIncrementState extends CounterState{
  // CounterIncrementState({required super.counterValue});
  const CounterIncrementState(int increaseValue) : super(counterValue: increaseValue);

}

final class CounterDecrementState extends CounterState {
  // CounterIncrementState({required super.counterValue});
  const CounterDecrementState(int decreaseValue) : super(counterValue: decreaseValue);
}
