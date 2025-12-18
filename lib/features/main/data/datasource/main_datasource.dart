import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:my_car/core/exceptions/error_handle.dart';
import 'package:my_car/core/local_storage/storage_keys.dart';
import 'package:my_car/core/local_storage/storage_repository.dart';
import 'package:my_car/core/singletons/dio_settings.dart';
import 'package:my_car/core/singletons/service_locator.dart';
import 'package:my_car/features/main/data/model/event/event_model.dart';
import 'package:my_car/features/main/data/model/event_data/event_data_model.dart';
import 'package:my_car/features/main/domain/entity/event_data_entity.dart';

abstract class MainDataSource {
  Future<bool> createEvent({required EventDataEntity event});
  Future<List<EventDataModel>> getEvent();
}

class MainDataSourceImpl extends MainDataSource {
  Dio get dio => serviceLocator<DioSettings>().dio;
  ErrorHandle handle = ErrorHandle();

  @override
  Future<bool> createEvent({required EventDataEntity event}) async {
    List<EventDataModel> list =  StorageRepository.getList(StorageKeys.EVENTS).map((json) => EventDataModel.fromJson(jsonDecode(json))).toList();
    list.add(EventDataModel(
      event: EventModel(
        name: event.event.name,
        type: event.event.type,
      ),
      commit: event.commit,
      image: event.image
    ));
    StorageRepository.putList(StorageKeys.EVENTS, list.map((json) => jsonEncode(json.toJson())).toList());
    return true;
  }

  @override
  Future<List<EventDataModel>> getEvent() async {
    List<EventDataModel> list =  StorageRepository.getList(StorageKeys.EVENTS).map((json) => EventDataModel.fromJson(jsonDecode(json))).toList();
    return list;
  }
}
