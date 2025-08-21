import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'counter_state.dart';

class CounterCubit extends Cubit<CounterState> {
  CounterCubit() : super(const CounterState(counter: 5));

  void incrementBy(int number) {
    emit(
      state.copyWith(
        counter: state.counter + number,
        transactionCounter: state.transactionCounter + 1,
      ),
    );
  }

  void reset() {
    emit(state.copyWith(counter: 0));
  }
}
