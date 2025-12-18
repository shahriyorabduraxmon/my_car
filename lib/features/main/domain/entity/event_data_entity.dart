import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:my_car/features/main/data/model/event_data/event_data_model.dart';
import 'package:my_car/features/main/domain/entity/event_entity.dart';

class EventDataEntity extends Equatable{
  @EventConverter()
  final EventEntity event;
  final String commit;
  final String image;

  const EventDataEntity({
    this.event = const EventEntity(),
    this.commit = '',
    this.image = '',
  });

  @override
  List<Object?> get props => [
    event,
    commit,
    image,
  ];
}

class EventDataConverter implements JsonConverter<EventDataEntity, Map<String, dynamic>?> {
  const EventDataConverter();
  @override
  EventDataEntity fromJson(Map<String, dynamic>? json) => EventDataModel.fromJson(json ?? {});

  @override
  Map<String, dynamic>? toJson(EventDataEntity object) => {};
}