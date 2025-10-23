import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:todos_api/todos_api.dart';
import 'package:todos_repository/todos_repository.dart';
import 'package:flutter_todos/edit_todo/bloc/edit_todo_bloc.dart';

class _FakeRepo extends Mock implements TodosRepository {}

class _FakeTodo extends Fake implements Todo {}

void main() {
  setUpAll(() {
    registerFallbackValue(_FakeTodo());
  });

  group('EditTodoBloc', () {
    test('submitting saves todo', () async {
      final repo = _FakeRepo();
      when(() => repo.saveTodo(any())).thenAnswer((_) async {});

      final bloc = EditTodoBloc(todosRepository: repo);
      bloc.add(const EditTodoTitleChanged('Hello'));
      bloc.add(const EditTodoDescriptionChanged('Desc'));
      bloc.add(const EditTodoSubmitted());

      await untilCalled(() => repo.saveTodo(any()));
      verify(() => repo.saveTodo(any())).called(1);
      await bloc.close();
    });
  });
}
