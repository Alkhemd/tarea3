import 'package:flutter_test/flutter_test.dart';
import 'package:todos_api/todos_api.dart';
import 'package:todos_repository/todos_repository.dart';
import 'package:flutter_todos/todos_overview/bloc/todos_overview_bloc.dart';

class _FakeApi implements TodosApi {
  const _FakeApi();

  @override
  Stream<List<Todo>> getTodos() async* {
    yield [];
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
  test('TodosOverviewBloc initial state', () {
    final repo = TodosRepository(todosApi: const _FakeApi());
    final bloc = TodosOverviewBloc(todosRepository: repo);
    expect(bloc.state.status, TodosOverviewStatus.initial);
    bloc.close();
  });
}
