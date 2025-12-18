import 'package:json_annotation/json_annotation.dart';
import 'package:my_car/features/main/data/model/event/event_model.dart';
import 'package:my_car/features/main/domain/entity/event_data_entity.dart';

part 'event_data_model.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class EventDataModel extends EventDataEntity {
  @override
  final EventModel event;

  const EventDataModel({
    this.event = const EventModel(name: '', type: ''),
    super.commit,
    super.image,
  }) : super(event: event);

  factory EventDataModel.fromJson(Map<String, dynamic> json) => _$EventDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$EventDataModelToJson(this);
}