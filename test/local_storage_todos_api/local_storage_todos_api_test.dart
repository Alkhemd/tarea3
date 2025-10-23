import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:local_storage_todos_api/local_storage_todos_api.dart';
import 'package:todos_api/todos_api.dart';

void main() {
  test('LocalStorageTodosApi save and get todos', () async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final api = LocalStorageTodosApi(plugin: prefs);

    final todo = Todo(title: 't1');
    await api.saveTodo(todo);

    final todos = await api.getTodos().first;
    expect(todos.length, 1);
    expect(todos.first.title, 't1');
  });
}
