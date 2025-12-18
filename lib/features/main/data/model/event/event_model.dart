import 'package:json_annotation/json_annotation.dart';
import 'package:my_car/features/main/domain/entity/event_entity.dart';

part 'event_model.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class EventModel extends EventEntity {
  const EventModel({
    super.name,
    super.type,
  });

  factory EventModel.fromJson(Map<String, dynamic> json) => _$EventModelFromJson(json);

  Map<String, dynamic> toJson() => _$EventModelToJson(this);
}