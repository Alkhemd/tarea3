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
    final isNewTodo = state.isNewTodo;
    
    return Scaffold(
      appBar: AppBar(
        title: Text(isNewTodo ? 'Add Todo' : 'Edit Todo'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextFormField(
              key: const Key('editTodoView_title_textFormField'),
              initialValue: state.title,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
              decoration: const InputDecoration(
                hintText: 'Title',
                border: InputBorder.none,
                hintStyle: TextStyle(color: Colors.grey),
              ),
              maxLines: null,
              onChanged: (v) =>
                  context.read<EditTodoBloc>().add(EditTodoTitleChanged(v)),
            ),
            const SizedBox(height: 8),
            TextFormField(
              key: const Key('editTodoView_description_textFormField'),
              initialValue: state.description,
              style: const TextStyle(fontSize: 16),
              decoration: const InputDecoration(
                hintText: 'Description',
                border: InputBorder.none,
                hintStyle: TextStyle(color: Colors.grey),
              ),
              maxLines: null,
              onChanged: (v) => context.read<EditTodoBloc>().add(
                EditTodoDescriptionChanged(v),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.read<EditTodoBloc>().add(const EditTodoSubmitted());
        },
        child: const Icon(Icons.check),
      ),
    );
  }
}
