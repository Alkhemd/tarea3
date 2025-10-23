import 'package:flutter_test/flutter_test.dart';
import 'package:todos_api/src/models/todo.dart';

void main() {
  test('Todo serializes and deserializes', () {
    final t = Todo(title: 'hello', description: 'desc');
    final json = t.toJson();
    final t2 = Todo.fromJson(json);
    expect(t2.title, equals('hello'));
    expect(t2.description, equals('desc'));
    expect(t2.id, isNotEmpty);
  });
}
