import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:todos_repository/todos_repository.dart';
import 'package:todos_api/todos_api.dart';
import 'package:flutter_todos/todos_overview/models/models.dart';

part 'todos_overview_event.dart';
part 'todos_overview_state.dart';

class TodosOverviewBloc extends Bloc<TodosOverviewEvent, TodosOverviewState> {
  final TodosRepository todosRepository;
  StreamSubscription<List<Todo>>? _sub;

  TodosOverviewBloc({required this.todosRepository})
    : super(const TodosOverviewState()) {
    on<TodosOverviewSubscriptionRequested>(_onSubscriptionRequested);
    on<_TodosUpdated>((event, emit) => _onTodosUpdated(event.todos, emit));
    on<TodosOverviewTodoCompletionToggled>(_onTodoCompletionToggled);
    on<TodosOverviewTodoDeleted>(_onTodoDeleted);
    on<TodosOverviewUndoDeletionRequested>(_onUndoDeletionRequested);
    on<TodosOverviewFilterChanged>(_onFilterChanged);
    on<TodosOverviewToggleAllRequested>(_onToggleAllRequested);
    on<TodosOverviewClearCompletedRequested>(_onClearCompletedRequested);
  }

  Future<void> _onSubscriptionRequested(
    TodosOverviewSubscriptionRequested event,
    Emitter<TodosOverviewState> emit,
  ) async {
    await _sub?.cancel();
    emit(state.copyWith(status: () => TodosOverviewStatus.loading));
    _sub = todosRepository.getTodos().listen(
      (list) => add(_TodosUpdated(list)),
    );
  }

  // Internal event to update todos from stream
  void _onTodosUpdated(List<Todo> todos, Emitter<TodosOverviewState> emit) {
    emit(
      state.copyWith(
        status: () => TodosOverviewStatus.success,
        todos: () => todos,
      ),
    );
  }

  Future<void> _onTodoCompletionToggled(
    TodosOverviewTodoCompletionToggled event,
    Emitter<TodosOverviewState> emit,
  ) async {
    final toggled = event.todo.copyWith(isCompleted: event.isCompleted);
    await todosRepository.saveTodo(toggled);
  }

  Future<void> _onTodoDeleted(
    TodosOverviewTodoDeleted event,
    Emitter<TodosOverviewState> emit,
  ) async {
    await todosRepository.deleteTodo(event.todo.id);
    emit(state.copyWith(lastDeletedTodo: () => event.todo));
  }

  Future<void> _onUndoDeletionRequested(
    TodosOverviewUndoDeletionRequested event,
    Emitter<TodosOverviewState> emit,
  ) async {
    final last = state.lastDeletedTodo;
    if (last != null) await todosRepository.saveTodo(last);
    emit(state.copyWith(lastDeletedTodo: () => null));
  }

  Future<void> _onFilterChanged(
    TodosOverviewFilterChanged event,
    Emitter<TodosOverviewState> emit,
  ) async {
    emit(state.copyWith(filter: () => event.filter));
  }

  Future<void> _onToggleAllRequested(
    TodosOverviewToggleAllRequested event,
    Emitter<TodosOverviewState> emit,
  ) async {
    final allComplete = state.todos.every((t) => t.isCompleted);
    await todosRepository.completeAll(isCompleted: !allComplete);
  }

  Future<void> _onClearCompletedRequested(
    TodosOverviewClearCompletedRequested event,
    Emitter<TodosOverviewState> emit,
  ) async {
    await todosRepository.clearCompleted();
  }

  @override
  Future<void> close() async {
    await _sub?.cancel();
    return super.close();
  }
}

// Private event used to deliver stream updates into Bloc
final class _TodosUpdated extends TodosOverviewEvent {
  const _TodosUpdated(this.todos);
  final List<Todo> todos;

  @override
  List<Object> get props => [todos];
}
