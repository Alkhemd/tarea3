part of 'stats_bloc.dart';

final class StatsState extends Equatable {
  const StatsState({this.total = 0, this.active = 0, this.completed = 0});

  final int total;
  final int active;
  final int completed;

  @override
  List<Object?> get props => [total, active, completed];
}
