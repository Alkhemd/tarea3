import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:flutter_todos/edit_todo/edit_todo.dart';
import 'package:todos_repository/todos_repository.dart';
import 'package:todos_api/todos_api.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class _FakeRepo extends Mock implements TodosRepository {}

class _FakeTodo extends Fake implements Todo {}

void main() {
  setUpAll(() {
    registerFallbackValue(_FakeTodo());
  });

  testWidgets('EditTodoView submits and calls save', (tester) async {
    final repo = _FakeRepo();
    when(() => repo.saveTodo(any())).thenAnswer((_) async {});

    // Provide the bloc and view directly
    await tester.pumpWidget(
      MaterialApp(
        home: RepositoryProvider<TodosRepository>.value(
          value: repo,
          child: BlocProvider(
            create: (context) => EditTodoBloc(todosRepository: repo),
            child: const EditTodoView(),
          ),
        ),
      ),
    );

    await tester.pumpAndSettle();

    // Enter title and description
    await tester.enterText(
      find.byKey(const Key('editTodoView_title_textFormField')),
      'Title X',
    );
    await tester.enterText(
      find.byKey(const Key('editTodoView_description_textFormField')),
      'Desc X',
    );

    await tester.tap(find.text('Add'));
    await tester.pumpAndSettle();

    verify(() => repo.saveTodo(any())).called(1);
  });
}
