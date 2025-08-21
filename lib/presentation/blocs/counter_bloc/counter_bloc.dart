import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

part 'counter_event.dart';
part 'counter_state.dart';

class CounterBloc extends Bloc<CounterEvent, CounterState> {
  CounterBloc() : super(CounterState()) {
    on<CounterIncresed>(_onCounterIncresed);
    on<CounterReseted>(_onCounterReseted);
  }

  void _onCounterIncresed(CounterIncresed event, Emitter<CounterState> emit) {
    emit(
      state.copyWith(
        counter: state.counter + event.value,
        transactionCounter: state.transactionCounter + 1,
      ),
    );
  }

  void _onCounterReseted(CounterReseted event, Emitter<CounterState> emit) {
    emit(state.copyWith(counter: 0));
  }
}
