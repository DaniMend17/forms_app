import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forms_app/presentation/blocs/counter_cubit/counter_cubit.dart';

class CubitCounterScreen extends StatelessWidget {
  const CubitCounterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => CounterCubit(),
      child: const _CubitCounterView(),
    );
  }
}

class _CubitCounterView extends StatelessWidget {
  const _CubitCounterView();

  void increaseBy(BuildContext context, {number = 1}) {
    context.read<CounterCubit>().incrementBy(number);
  }

  @override
  Widget build(BuildContext context) {
    // final counterState = context.watch<CounterCubit>().state;
    return Scaffold(
      appBar: AppBar(
        // title: Text('Cubit counter: ${counterState.transactionCounter}'),
        title: context.select((CounterCubit value) {
          return Text('Cubit counter: ${value.state.transactionCounter}');
        }),
        actions: [
          IconButton(
            onPressed: () {
              context.read<CounterCubit>().reset();
            },
            icon: const Icon(Icons.refresh_rounded),
          ),
        ],
      ),
      body: BlocBuilder<CounterCubit, CounterState>(
        builder: (context, state) {
          return Center(child: Text('Counter state: ${state.counter}'));
        },
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            heroTag: 1,
            child: const Text('+3'),
            onPressed: () {
              increaseBy(context, number: 3);
            },
          ),
          const SizedBox(height: 15),
          FloatingActionButton(
            heroTag: 2,
            child: const Text('+2'),
            onPressed: () {
              increaseBy(context, number: 2);
            },
          ),
          const SizedBox(height: 15),
          FloatingActionButton(
            heroTag: 3,
            child: const Text('+1'),
            onPressed: () {
              increaseBy(context);
            },
          ),
        ],
      ),
    );
  }
}
