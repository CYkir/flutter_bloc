import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'counter_event.dart';
part 'counter_state.dart';

class CounterBloc extends Bloc<CounterEvent, CounterState> {
  CounterBloc() : super(CounterInitial()) {
    on<CounterIncrement>((event, emit) {
      // TODO: implement event handler
      emit(CounterIncrementState(state.counterValue + 1));
    });

    on<CounterDecrement>((event, emit) {
      if (state.counterValue <= 0) {
        emit(const CounterInitial());
      } else {
        emit(CounterDecrementState(state.counterValue - 1));
      }
    });

    on<CounterReset>((event, emit) {
      emit(const CounterInitial());
    });
  }
}
