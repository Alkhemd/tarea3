import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:todos_api/todos_api.dart';
import 'package:todos_repository/todos_repository.dart';
import 'package:flutter_todos/todos_overview/todos_overview_page.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_todos/todos_overview/bloc/todos_overview_bloc.dart';

class _FakeTodosApi implements TodosApi {
  const _FakeTodosApi();

  @override
  Stream<List<Todo>> getTodos() => Stream.value([
    Todo(id: '1', title: 'one', description: ''),
    Todo(id: '2', title: 'two', description: '', isCompleted: true),
  ]);

  @override
  Future<void> saveTodo(Todo todo) async {}

  @override
  Future<void> deleteTodo(String id) async {}

  @override
  Future<int> clearCompleted() async => 0;

  @override
  Future<int> completeAll({required bool isCompleted}) async => 0;

  @override
  Future<void> close() async {}
}

void main() {
  testWidgets('navigates to stats page and shows counts', (tester) async {
    final repo = TodosRepository(todosApi: const _FakeTodosApi());

    await tester.pumpWidget(
      RepositoryProvider<TodosRepository>.value(
        value: repo,
        child: MaterialApp(
          home: BlocProvider(
            create: (_) =>
                TodosOverviewBloc(todosRepository: repo)
                  ..add(const TodosOverviewSubscriptionRequested()),
            child: const TodosOverviewPage(),
          ),
        ),
      ),
    );

    // Open the stats page via the AppBar IconButton
    await tester.tap(find.byTooltip('Stats'));
    await tester.pumpAndSettle();

    // Verify stats values
    expect(find.text('Total: 2'), findsOneWidget);
    expect(find.text('Active: 1'), findsOneWidget);
    expect(find.text('Completed: 1'), findsOneWidget);
  });
}
