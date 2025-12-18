import 'package:flutter/material.dart';
import 'package:my_car/features/main/domain/entity/event_entity.dart';

class MainController {
  /// Event
  final ValueNotifier<EventEntity?> selectEventCtr = ValueNotifier<EventEntity?>(null);
  final List<EventEntity> events = [
    EventEntity(
      name: "DTP",
      type: "ACCIDENT"
    ),
    EventEntity(
        name: "Texnik xizmat",
        type: "SERVICE"
    ),
    EventEntity(
        name: "Topshirish / transfer",
        type: "TRANSFER"
    ),
  ];


  /// Commit
  final TextEditingController commitCtr = TextEditingController();

  /// Image
  final ValueNotifier<String?> imageCtr = ValueNotifier<String?>(null);
}