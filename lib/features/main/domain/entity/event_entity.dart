import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:my_car/features/main/data/model/event/event_model.dart';

class EventEntity extends Equatable{
  final String type;
  final String name;

  const EventEntity({
    this.name = '',
    this.type = '',
  });

  @override
  List<Object?> get props => [
    name,
    type,
  ];
}

class EventConverter implements JsonConverter<EventEntity, Map<String, dynamic>?> {
  const EventConverter();
  @override
  EventEntity fromJson(Map<String, dynamic>? json) => EventModel.fromJson(json ?? {});

  @override
  Map<String, dynamic>? toJson(EventEntity object) => {};
}