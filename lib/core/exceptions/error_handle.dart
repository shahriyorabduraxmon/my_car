import 'package:dio/dio.dart';
import 'package:my_car/core/exceptions/exceptions.dart';
import 'package:my_car/core/exceptions/failures.dart';

class ErrorHandle {
  Future<R> apiCantrol<T, R>(
      {required Future<Response<T>?> Function() request, required R Function(T response) body}) async {
    try {
      final response = await request();
      if (response!.statusCode! >= 200 && response.statusCode! < 300) {
        return body(response.data as T);
      }
      if (response.statusCode! >= 500 && response.statusCode! < 600) {
        throw ServerException(
          statusCode: response.statusCode ?? 0,
          errorMessage: "LocaleKeys.server_failure_please_report_to_support.tr()",
        );
      }
      throw ServerException(
        statusCode: response.statusCode ?? 0,
        errorMessage: (response.data as Map<String, dynamic>)['detail'].toString(),
      );
    } on ServerException {
      rethrow;
    } on DioException catch (e) {
      throw DioException(requestOptions: e.requestOptions);
    } on Exception catch (e) {
      throw ParsingException(errorMessage: e.toString());
    }
  }
}
