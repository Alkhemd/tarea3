import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_todos/todos_overview/bloc/todos_overview_bloc.dart';
import 'package:todos_repository/todos_repository.dart';
import 'package:flutter_todos/todos_overview/view/todo_list_tile.dart';
import 'package:flutter_todos/todos_overview/view/todos_overview_filter_button.dart';
import 'package:flutter_todos/todos_overview/view/todos_overview_options_button.dart';

class TodosOverviewPage extends StatefulWidget {
  const TodosOverviewPage({super.key});

  @override
  State<TodosOverviewPage> createState() => _TodosOverviewPageState();
}

class _TodosOverviewPageState extends State<TodosOverviewPage> {
  late final TodosOverviewBloc _bloc;

  @override
  void initState() {
    super.initState();
    _bloc = TodosOverviewBloc(todosRepository: context.read<TodosRepository>());
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _bloc.add(const TodosOverviewSubscriptionRequested());
    });
  }

  @override
  void dispose() {
    _bloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider<TodosOverviewBloc>.value(
      value: _bloc,
      child: BlocListener<TodosOverviewBloc, TodosOverviewState>(
        listenWhen: (previous, current) =>
            previous.lastDeletedTodo != current.lastDeletedTodo &&
            current.lastDeletedTodo != null,
        listener: (context, state) {
          final deletedTodo = state.lastDeletedTodo!;
          final messenger = ScaffoldMessenger.of(context);
          messenger
            ..hideCurrentSnackBar()
            ..showSnackBar(
              SnackBar(
                content: Text('Deleted "${deletedTodo.title}"'),
                action: SnackBarAction(
                  label: 'Undo',
                  onPressed: () {
                    messenger.hideCurrentSnackBar();
                    context
                        .read<TodosOverviewBloc>()
                        .add(const TodosOverviewUndoDeletionRequested());
                  },
                ),
              ),
            );
        },
        child: Scaffold(
          appBar: AppBar(
            title: const Text('Flutter Todos'),
            actions: const [
              TodosOverviewFilterButton(),
              TodosOverviewOptionsButton(),
            ],
          ),
          body: BlocBuilder<TodosOverviewBloc, TodosOverviewState>(
            builder: (context, state) {
              if (state.status == TodosOverviewStatus.loading) {
                return const Center(child: CircularProgressIndicator());
              }

              if (state.status == TodosOverviewStatus.failure) {
                return const Center(child: Text('Failed to load todos'));
              }

              final todos = state.filteredTodos.toList();
              if (todos.isEmpty) {
                return const Center(
                  child: Text(
                    'No todos yet',
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                );
              }

              return ListView.builder(
                itemCount: todos.length,
                itemBuilder: (context, index) => TodoListTile(todo: todos[index]),
              );
            },
          ),
        ),
      ),
    );
  }
}
