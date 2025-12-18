import 'package:my_car/core/exceptions/failures.dart';
import 'package:my_car/core/singletons/service_locator.dart';
import 'package:my_car/core/usecases/usecase.dart';
import 'package:my_car/core/utils/either.dart';
import 'package:my_car/features/main/domain/entity/event_data_entity.dart';
import 'package:my_car/features/main/data/repositories/main_repositories.dart';
import 'package:my_car/features/main/domain/repositories/main_repo.dart';

class GetEventUseCase extends UseCase<List<EventDataEntity>, NoParams> {
  final MainRepo repository = serviceLocator<MainRepoImpl>();

  @override
  Future<Either<Failure, List<EventDataEntity>>> call(NoParams parm) async => await repository.getEvent();
}