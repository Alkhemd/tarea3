import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_todos/todos_overview/bloc/todos_overview_bloc.dart';

class TodosOverviewOptionsButton extends StatelessWidget {
  const TodosOverviewOptionsButton({super.key});

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      icon: const Icon(Icons.more_vert),
      onSelected: (value) {
        switch (value) {
          case 'toggle_all':
            context.read<TodosOverviewBloc>().add(
              const TodosOverviewToggleAllRequested(),
            );
            break;
          case 'clear_completed':
            context.read<TodosOverviewBloc>().add(
              const TodosOverviewClearCompletedRequested(),
            );
            break;
        }
      },
      itemBuilder: (context) => [
        const PopupMenuItem(value: 'toggle_all', child: Text('Toggle all')),
        const PopupMenuItem(
          value: 'clear_completed',
          child: Text('Clear completed'),
        ),
      ],
    );
  }
}
