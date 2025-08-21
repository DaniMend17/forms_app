import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forms_app/presentation/blocs/counter_bloc/counter_bloc.dart';

class BlockCounterScreen extends StatelessWidget {
  const BlockCounterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => CounterBloc(),
      child: _BlocCounterView(),
    );
  }
}

class _BlocCounterView extends StatelessWidget {
  const _BlocCounterView();

  void incrementBy(BuildContext context, [int value = 1]) {
    context.read<CounterBloc>().add(CounterIncresed(value: value));
  }

  void reset(BuildContext context) {
    context.read<CounterBloc>().add(CounterReseted());
  }

  @override
  Widget build(BuildContext context) {
    final counterState = context.watch<CounterBloc>().state;

    return Scaffold(
      appBar: AppBar(
        title: Text('Block counter ${counterState.transactionCounter}'),
        // title: context.select(
        //   (CounterBloc value) =>
        //       Text('Block counter ${value.state.transactionCounter}'),
        // ),
        actions: [
          IconButton(
            onPressed: () {
              reset(context);
            },
            icon: const Icon(Icons.refresh_rounded),
          ),
        ],
      ),
      // body: Center(child: Text('Counter valule: ')),
      body: context.select(
        (CounterBloc counterBloc) =>
            Center(child: Text('Counter valule: ${counterBloc.state.counter}')),
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            heroTag: 1,
            child: const Text('+3'),
            onPressed: () {
              incrementBy(context, 3);
            },
          ),
          const SizedBox(height: 15),
          FloatingActionButton(
            heroTag: 2,
            child: const Text('+2'),
            onPressed: () {
              incrementBy(context, 2);
            },
          ),
          const SizedBox(height: 15),
          FloatingActionButton(
            heroTag: 3,
            child: const Text('+1'),
            onPressed: () {
              incrementBy(context);
            },
          ),
        ],
      ),
    );
  }
}
