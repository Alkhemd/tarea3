import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todos_api/todos_api.dart';
import 'package:flutter_todos/todos_overview/bloc/todos_overview_bloc.dart';
import 'package:todos_repository/todos_repository.dart';
import 'package:flutter_todos/todos_overview/view/todo_list_tile.dart';
import 'package:flutter_todos/todos_overview/view/todos_overview_filter_button.dart';
import 'package:flutter_todos/todos_overview/view/todos_overview_options_button.dart';
import 'package:flutter_todos/stats/view/stats_page.dart';

class TodosOverviewPage extends StatefulWidget {
  const TodosOverviewPage({super.key});

  @override
  State<TodosOverviewPage> createState() => _TodosOverviewPageState();
}

class _TodosOverviewPageState extends State<TodosOverviewPage> {
  late final TextEditingController _controller;
  late final TodosOverviewBloc _bloc;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
    _bloc = TodosOverviewBloc(todosRepository: context.read<TodosRepository>());
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _bloc.add(const TodosOverviewSubscriptionRequested());
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _bloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider<TodosOverviewBloc>.value(
      value: _bloc,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Todos'),
          actions: [
            const TodosOverviewFilterButton(),
            const TodosOverviewOptionsButton(),
            IconButton(
              tooltip: 'Stats',
              icon: const Icon(Icons.show_chart),
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute<Widget>(builder: (_) => const StatsPage()),
              ),
            ),
          ],
        ),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  Expanded(child: TextField(controller: _controller)),
                  ElevatedButton(
                    onPressed: () async {
                      final text = _controller.text.trim();
                      if (text.isNotEmpty) {
                        await context.read<TodosRepository>().saveTodo(
                          Todo(title: text),
                        );
                        _controller.clear();
                      }
                    },
                    child: const Text('Add'),
                  ),
                ],
              ),
            ),
            Expanded(
              child: BlocBuilder<TodosOverviewBloc, TodosOverviewState>(
                builder: (context, state) {
                  final todos = state.filteredTodos.toList();
                  if (todos.isEmpty)
                    return const Center(child: Text('No todos yet'));
                  return ListView.builder(
                    itemCount: todos.length,
                    itemBuilder: (context, index) =>
                        TodoListTile(todo: todos[index]),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
