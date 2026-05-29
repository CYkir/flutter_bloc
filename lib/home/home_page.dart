import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_counter_bloc/bloc/counter/counter_bloc.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    debugPrint('Call function Build');
    return Scaffold(
      appBar: AppBar(title: Text('Latihan Counter BLoC')),
      body: BlocListener<CounterBloc, CounterState>(
        listener: (context, state) {
          // TODO: implement listener
          if (state.counterValue == 10) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text('Sudah Selesai')));
          }
        },
        child: BlocBuilder<CounterBloc, CounterState>(
          builder: (context, state) {
            return Center(
              child: Text(
                '${state.counterValue}',
                style: TextStyle(fontSize: 30),
              ),
            );
          },
        ),
      ),

      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,

        children: [
          FloatingActionButton(
            onPressed: () {
              context.read<CounterBloc>().add(CounterIncrement());
            },
            child: Icon(Icons.add),
          ),

          SizedBox(height: 10),

          FloatingActionButton(
            onPressed: () {
              context.read<CounterBloc>().add(CounterDecrement());
            },
            child: Icon(Icons.remove),
          ),
          SizedBox(height: 10),
          FloatingActionButton(
            onPressed: () {
              context.read<CounterBloc>().add(CounterReset());
            },
            child: Icon(Icons.delete),
          ),
        ],
      ),
    );
  }
}
