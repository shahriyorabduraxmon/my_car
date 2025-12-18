import 'package:dio/dio.dart';
import 'package:my_car/core/exceptions/exceptions.dart';
import 'package:my_car/core/exceptions/failures.dart';
import 'package:my_car/core/singletons/api_constants.dart';
import 'package:my_car/core/utils/either.dart';
import 'package:my_car/features/main/domain/entity/event_data_entity.dart';
import 'package:my_car/features/main/data/datasource/main_datasource.dart';
import 'package:my_car/features/main/domain/repositories/main_repo.dart';

class MainRepoImpl extends MainRepo {
  final MainDataSourceImpl dataSource;

  MainRepoImpl({required this.dataSource});

  @override
  Future<Either<Failure, bool>> createEvent({required EventDataEntity event}) async {
    bool hasInternet = await isInternetConnected();
    if (!hasInternet) {
      return Left(const NetworkFailure(errorMessage: 'Please check your network!'));
    }
    try {
      final result = await dataSource.createEvent(event: event);
      return Right(result);
    } on DioException {
      return Left(const DioFailure());
    } on ParsingException catch (e) {
      return Left(ParsingFailure(errorMessage: e.errorMessage));
    } on ServerException catch (e) {
      return Left(ServerFailure(
        errorMessage: e.errorMessage,
        statusCode: e.statusCode,
      ));
    }
  }

  @override
  Future<Either<Failure, List<EventDataEntity>>> getEvent() async {
    bool hasInternet = await isInternetConnected();
    if (!hasInternet) {
      return Left(const NetworkFailure(errorMessage: 'Please check your network!'));
    }
    try {
      final result = await dataSource.getEvent();
      return Right(result);
    } on DioException {
      return Left(const DioFailure());
    } on ParsingException catch (e) {
      return Left(ParsingFailure(errorMessage: e.errorMessage));
    } on ServerException catch (e) {
      return Left(ServerFailure(
        errorMessage: e.errorMessage,
        statusCode: e.statusCode,
      ));
    }
  }
}
