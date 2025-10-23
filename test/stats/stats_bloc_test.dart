import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:todos_api/todos_api.dart';
import 'package:todos_repository/todos_repository.dart';

import 'package:flutter_todos/stats/bloc/stats_bloc.dart';

class _FakeTodosApi implements TodosApi {
  const _FakeTodosApi();

  @override
  Stream<List<Todo>> getTodos() {
    // emit three todos: 2 active, 1 completed
    final todos = [
      Todo(id: '1', title: 'a', description: ''),
      Todo(id: '2', title: 'b', description: '', isCompleted: true),
      Todo(id: '3', title: 'c', description: ''),
    ];
    return Stream.value(todos);
  }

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
  group('StatsBloc', () {
    test('emits correct counts when todos stream updates', () async {
      final api = const _FakeTodosApi();
      final repo = TodosRepository(todosApi: api);

      final bloc = StatsBloc(todosRepository: repo);

      bloc.add(const StatsSubscriptionRequested());

      // wait a tick for stream to be processed
      await Future<void>.delayed(const Duration(milliseconds: 10));

      final state = bloc.state;
      expect(state.total, 3);
      expect(state.active, 2);
      expect(state.completed, 1);

      await bloc.close();
    });
  });
}
