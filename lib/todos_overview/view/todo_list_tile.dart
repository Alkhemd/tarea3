import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_todos/edit_todo/view/edit_todo_page.dart';
import 'package:flutter_todos/todos_overview/bloc/todos_overview_bloc.dart';
import 'package:todos_api/todos_api.dart';

class TodoListTile extends StatelessWidget {
  const TodoListTile({required this.todo, super.key});

  final Todo todo;

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<TodosOverviewBloc>();
    return ListTile(
      title: Text(todo.title),
      subtitle: Text(todo.description),
      leading: Checkbox(
        value: todo.isCompleted,
        onChanged: (v) => bloc.add(
          TodosOverviewTodoCompletionToggled(
            todo: todo,
            isCompleted: v ?? false,
          ),
        ),
      ),
      trailing: IconButton(
        icon: const Icon(Icons.delete),
        onPressed: () {
          bloc.add(TodosOverviewTodoDeleted(todo));
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: const Text('Todo deleted'),
              action: SnackBarAction(
                label: 'Undo',
                onPressed: () =>
                    bloc.add(const TodosOverviewUndoDeletionRequested()),
              ),
            ),
          );
        },
      ),
      onTap: () {
        Navigator.of(context).push(EditTodoPage.route(todo: todo));
      },
    );
  }
}
