import 'package:my_car/core/exceptions/failures.dart';
import 'package:my_car/core/utils/either.dart';
import 'package:my_car/features/main/domain/entity/event_data_entity.dart';

abstract class MainRepo {
  Future<Either<Failure, bool>> createEvent({required EventDataEntity event});
  Future<Either<Failure, List<EventDataEntity>>> getEvent();
}
