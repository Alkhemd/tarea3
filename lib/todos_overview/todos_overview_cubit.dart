import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:todos_api/todos_api.dart';
import 'package:todos_repository/todos_repository.dart';

class TodosOverviewState {
  final List<Todo> todos;
  TodosOverviewState(this.todos);
}

class TodosOverviewCubit extends Cubit<TodosOverviewState> {
  final TodosRepository todosRepository;
  StreamSubscription<List<Todo>>? _sub;

  TodosOverviewCubit({required this.todosRepository})
    : super(TodosOverviewState(const [])) {
    _sub = todosRepository.getTodos().listen(
      (list) => emit(TodosOverviewState(list)),
    );
  }

  Future<void> addTodo(String title) async {
    final todo = Todo(title: title);
    await todosRepository.saveTodo(todo);
  }

  @override
  Future<void> close() {
    _sub?.cancel();
    return super.close();
  }
}
