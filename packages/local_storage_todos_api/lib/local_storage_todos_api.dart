import 'dart:async';
import 'dart:convert';

import 'package:rxdart/subjects.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:todos_api/todos_api.dart';

class LocalStorageTodosApi extends TodosApi {
  LocalStorageTodosApi({required SharedPreferences plugin}) : _plugin = plugin {
    _init();
  }

  final SharedPreferences _plugin;

  static const _kTodosKey = '__todos_collection_key__';

  late final _controller = BehaviorSubject<List<Todo>>.seeded(const []);

  void _init() {
    final jsonStr = _plugin.getString(_kTodosKey);
    if (jsonStr != null) {
      final decoded = json.decode(jsonStr) as List<dynamic>;
      final list = decoded
          .map((e) => Todo.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList();
      _controller.add(list);
    } else {
      _controller.add(const []);
    }
  }

  @override
  Stream<List<Todo>> getTodos() => _controller.stream.asBroadcastStream();

  Future<void> _save(List<Todo> todos) async {
    await _plugin.setString(
      _kTodosKey,
      json.encode(todos.map((t) => t.toJson()).toList()),
    );
  }

  @override
  Future<void> saveTodo(Todo todo) async {
    final todos = [..._controller.value];
    final index = todos.indexWhere((t) => t.id == todo.id);
    if (index >= 0) {
      todos[index] = todo;
    } else {
      todos.add(todo);
    }
    _controller.add(todos);
    await _save(todos);
  }

  @override
  Future<void> deleteTodo(String id) async {
    final todos = [..._controller.value];
    todos.removeWhere((t) => t.id == id);
    _controller.add(todos);
    await _save(todos);
  }

  @override
  Future<int> clearCompleted() async {
    final todos = [..._controller.value];
    final initial = todos.length;
    todos.removeWhere((t) => t.isCompleted);
    _controller.add(todos);
    await _save(todos);
    return initial - todos.length;
  }

  @override
  Future<int> completeAll({required bool isCompleted}) async {
    final todos = _controller.value
        .map((t) => t.copyWith(isCompleted: isCompleted))
        .toList();
    _controller.add(todos);
    await _save(todos);
    return todos.length;
  }

  @override
  Future<void> close() async {
    await _controller.close();
  }
}
