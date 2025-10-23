import 'package:flutter/material.dart';
import 'package:todos_api/todos_api.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todos_repository/todos_repository.dart';
import 'package:flutter_todos/edit_todo/bloc/edit_todo_bloc.dart';

class EditTodoPage extends StatelessWidget {
  const EditTodoPage({super.key, this.todo});

  final Todo? todo;

  static Route<void> route({Todo? todo}) {
    return MaterialPageRoute<void>(
      fullscreenDialog: true,
      builder: (context) => BlocProvider(
        create: (context) => EditTodoBloc(
          todosRepository: context.read<TodosRepository>(),
          initialTodo: todo,
        ),
        child: EditTodoPage(todo: todo),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<EditTodoBloc, EditTodoState>(
      listenWhen: (previous, current) =>
          previous.status != current.status &&
          current.status == EditTodoStatus.success,
      listener: (context, state) => Navigator.of(context).pop(),
      child: const EditTodoView(),
    );
  }
}

class EditTodoView extends StatelessWidget {
  const EditTodoView({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<EditTodoBloc>().state;
    return Scaffold(
      appBar: AppBar(title: Text(state.isNewTodo ? 'Add Todo' : 'Edit Todo')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextFormField(
              key: const Key('editTodoView_title_textFormField'),
              initialValue: state.title,
              decoration: const InputDecoration(labelText: 'Title'),
              onChanged: (v) =>
                  context.read<EditTodoBloc>().add(EditTodoTitleChanged(v)),
            ),
            TextFormField(
              key: const Key('editTodoView_description_textFormField'),
              initialValue: state.description,
              decoration: const InputDecoration(labelText: 'Description'),
              onChanged: (v) => context.read<EditTodoBloc>().add(
                EditTodoDescriptionChanged(v),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                ElevatedButton(
                  onPressed: () => context.read<EditTodoBloc>().add(
                    const EditTodoSubmitted(),
                  ),
                  child: state.isNewTodo
                      ? const Text('Add')
                      : const Text('Save'),
                ),
                const SizedBox(width: 12),
                if (!state.isNewTodo)
                  OutlinedButton(
                    onPressed: () async {
                      final todo = state.initialTodo!;
                      final navigator = Navigator.of(context);
                      await context.read<TodosRepository>().deleteTodo(todo.id);
                      navigator.pop();
                    },
                    child: const Text('Delete'),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
