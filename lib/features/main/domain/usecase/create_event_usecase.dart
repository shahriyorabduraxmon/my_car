import 'package:my_car/core/exceptions/failures.dart';
import 'package:my_car/core/singletons/service_locator.dart';
import 'package:my_car/core/usecases/usecase.dart';
import 'package:my_car/core/utils/either.dart';
import 'package:my_car/features/main/domain/entity/event_data_entity.dart';
import 'package:my_car/features/main/data/repositories/main_repositories.dart';
import 'package:my_car/features/main/domain/repositories/main_repo.dart';

class CreateEventUseCase extends UseCase<bool, EventDataEntity> {
  final MainRepo repository = serviceLocator<MainRepoImpl>();

  @override
  Future<Either<Failure, bool>> call(EventDataEntity event) async => await repository.createEvent(event: event);
}