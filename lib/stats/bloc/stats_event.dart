part of 'stats_bloc.dart';

sealed class StatsEvent extends Equatable {
  const StatsEvent();

  @override
  List<Object?> get props => [];
}

final class StatsSubscriptionRequested extends StatsEvent {
  const StatsSubscriptionRequested();
}

final class _StatsUpdated extends StatsEvent {
  const _StatsUpdated({
    required this.total,
    required this.active,
    required this.completed,
  });
  final int total;
  final int active;
  final int completed;

  @override
  List<Object?> get props => [total, active, completed];
}
