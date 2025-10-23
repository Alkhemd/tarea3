import 'package:todos_api/todos_api.dart';

class TodosRepository {
  final TodosApi todosApi;

  TodosRepository({required this.todosApi});

  Stream<List<Todo>> getTodos() => todosApi.getTodos();

  Future<void> saveTodo(Todo todo) => todosApi.saveTodo(todo);

  Future<void> deleteTodo(String id) => todosApi.deleteTodo(id);

  Future<int> clearCompleted() => todosApi.clearCompleted();

  Future<int> completeAll({required bool isCompleted}) =>
      todosApi.completeAll(isCompleted: isCompleted);

  void dispose() => todosApi.close();
}
