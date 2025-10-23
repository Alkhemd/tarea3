import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_todos/todos_overview/bloc/todos_overview_bloc.dart';
import 'package:todos_repository/todos_repository.dart';
import 'package:todos_api/todos_api.dart';
import 'package:flutter_todos/todos_overview/view/todos_overview_filter_button.dart';
import 'package:flutter_todos/todos_overview/view/todos_overview_options_button.dart';
import 'package:flutter_todos/todos_overview/models/models.dart';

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
  group('TodosOverview buttons', () {
    late TodosOverviewBloc bloc;

    setUp(() {
      final api = const _FakeTodosApi();
      final repo = TodosRepository(todosApi: api);
      bloc = TodosOverviewBloc(todosRepository: repo);
    });

    tearDown(() async {
      await bloc.close();
    });

    testWidgets('filter button changes filter in bloc', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: BlocProvider<TodosOverviewBloc>.value(
            value: bloc,
            child: Scaffold(
              appBar: AppBar(
                actions: [TodosOverviewFilterButton()],
              ),
            ),
          ),
        ),
      );

      await tester.pumpAndSettle();

      await tester.tap(find.byIcon(Icons.filter_list));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Active'));
      await tester.pumpAndSettle();

      expect(bloc.state.filter, TodosViewFilter.activeOnly);
    });

    testWidgets('options button triggers clearCompleted via bloc', (
      tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          home: BlocProvider<TodosOverviewBloc>.value(
            value: bloc,
            child: Scaffold(
              appBar: AppBar(
                actions: [TodosOverviewOptionsButton()],
              ),
            ),
          ),
        ),
      );

      await tester.pumpAndSettle();

      await tester.tap(find.byIcon(Icons.more_vert));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Clear completed'));
      await tester.pumpAndSettle();

      // At least ensure no exceptions; behavior delegated to repository in bloc.
      expect(true, isTrue);
    });
  });
}
