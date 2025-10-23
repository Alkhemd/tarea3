import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_todos/todos_overview/bloc/todos_overview_bloc.dart';
import 'package:flutter_todos/todos_overview/models/models.dart';

class TodosOverviewFilterButton extends StatelessWidget {
  const TodosOverviewFilterButton({super.key});

  @override
  Widget build(BuildContext context) {
    final filter = context.select(
      (TodosOverviewBloc bloc) => bloc.state.filter,
    );
    return PopupMenuButton<TodosViewFilter>(
      icon: const Icon(Icons.filter_list),
      onSelected: (f) =>
          context.read<TodosOverviewBloc>().add(TodosOverviewFilterChanged(f)),
      itemBuilder: (context) => <PopupMenuEntry<TodosViewFilter>>[
        CheckedPopupMenuItem(
          value: TodosViewFilter.all,
          checked: filter == TodosViewFilter.all,
          child: const Text('Show All'),
        ),
        CheckedPopupMenuItem(
          value: TodosViewFilter.activeOnly,
          checked: filter == TodosViewFilter.activeOnly,
          child: const Text('Show Active'),
        ),
        CheckedPopupMenuItem(
          value: TodosViewFilter.completedOnly,
          checked: filter == TodosViewFilter.completedOnly,
          child: const Text('Show Completed'),
        ),
      ],
    );
  }
}
