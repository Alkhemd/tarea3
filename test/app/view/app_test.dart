// Ignore for testing purposes
// ignore_for_file: prefer_const_constructors

import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_todos/app/app.dart';
import 'package:flutter_todos/todos_overview/todos_overview_page.dart';
import 'package:todos_api/todos_api.dart';
import 'package:todos_repository/todos_repository.dart';

class _FakeTodosApi implements TodosApi {
  const _FakeTodosApi();

  @override
  Stream<List<Todo>> getTodos() async* {
    yield const [];
  }

  @override
  Future<void> close() async {}

  @override
  Future<int> completeAll({required bool isCompleted}) async => 0;

  @override
  Future<int> clearCompleted() async => 0;

  @override
  Future<void> deleteTodo(String id) async {}

  @override
  Future<void> saveTodo(Todo todo) async {}
}

void main() {
  group('App', () {
    testWidgets('renders TodosOverviewPage', (tester) async {
      await tester.pumpWidget(
        App(
          createTodosRepository: () =>
              TodosRepository(todosApi: const _FakeTodosApi()),
        ),
      );
      expect(find.byType(TodosOverviewPage), findsOneWidget);
    });
  });
}
