import 'package:flutter_todos/app/app.dart';
import 'package:flutter_todos/bootstrap.dart';
import 'package:local_storage_todos_api/local_storage_todos_api.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:todos_repository/todos_repository.dart';
import 'package:todos_api/todos_api.dart';

Future<void> main() async {
  final prefs = await SharedPreferences.getInstance();
  final todosApi = LocalStorageTodosApi(plugin: prefs);
  final repository = TodosRepository(todosApi: todosApi);

  // Agregar tareas de prueba si el repositorio está vacío
  final todos = await repository.getTodos().first;
  if (todos.isEmpty) {
    await repository.saveTodo(
      Todo(
        id: '1',
        title: 'Tarea de ejemplo',
        description: 'Esta es una tarea de prueba para producción.',
      ),
    );
    await repository.saveTodo(
      Todo(
        id: '2',
        title: 'Otra tarea',
        description: 'Puedes editar o eliminar esta tarea.',
      ),
    );
  }

  await bootstrap(
    () => App(createTodosRepository: () => repository),
  );
}
