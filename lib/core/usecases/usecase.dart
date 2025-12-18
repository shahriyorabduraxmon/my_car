import 'package:equatable/equatable.dart';
import 'package:my_car/core/exceptions/failures.dart';
import 'package:my_car/core/utils/either.dart';

abstract class UseCase<Type, Params> {
  const UseCase();
  Future<Either<Failure, Type>> call(Params params);
}

abstract class StreamUseCase<Type, Params> {
  Stream<Type> call(Params params);
}

class NoParams extends Equatable {
  @override
  List<Object?> get props => [];
}
