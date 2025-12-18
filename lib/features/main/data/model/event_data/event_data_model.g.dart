// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'event_data_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EventDataModel _$EventDataModelFromJson(Map<String, dynamic> json) =>
    EventDataModel(
      event: json['event'] == null
          ? const EventModel(name: '', type: '')
          : EventModel.fromJson(json['event'] as Map<String, dynamic>),
      commit: json['commit'] as String? ?? '',
      image: json['image'] as String? ?? '',
    );

Map<String, dynamic> _$EventDataModelToJson(EventDataModel instance) =>
    <String, dynamic>{
      'commit': instance.commit,
      'image': instance.image,
      'event': instance.event,
    };
