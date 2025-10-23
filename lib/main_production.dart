import 'package:flutter_todos/app/app.dart';
import 'package:flutter_todos/bootstrap.dart';
import 'package:local_storage_todos_api/local_storage_todos_api.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:todos_repository/todos_repository.dart';

Future<void> main() async {
  final prefs = await SharedPreferences.getInstance();
  final todosApi = LocalStorageTodosApi(plugin: prefs);
  await bootstrap(
    () => App(createTodosRepository: () => TodosRepository(todosApi: todosApi)),
  );
}
