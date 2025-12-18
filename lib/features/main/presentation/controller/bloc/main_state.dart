part of 'main_bloc.dart';

class MainState extends Equatable {
  final List<EventDataEntity> events;
  final bool isUpdate;


  const MainState({
    this.events = const <EventDataEntity>[],
    this.isUpdate = true,
  });

  MainState copyWith({
    List<EventDataEntity>? events,
    bool? isUpdate,
  }) =>
      MainState(
        events: events ?? this.events,
        isUpdate: isUpdate ?? this.isUpdate,
      );

  @override
  List<Object> get props => [
    events,
    isUpdate,
  ];
}

