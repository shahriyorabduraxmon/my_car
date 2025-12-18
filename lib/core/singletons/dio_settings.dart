import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:my_car/core/singletons/api_constants.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

class DioSettings {
  BaseOptions _dioBaseOptions = BaseOptions(
    baseUrl: ApiConstants.baseUrl,
    connectTimeout: const Duration(milliseconds: 35000),
    receiveTimeout: const Duration(milliseconds: 35000),
    followRedirects: false,
    validateStatus: (status) => status != null && status <= 500,
  );

  void setBaseOptions({String? lang}) {
    _dioBaseOptions = BaseOptions(
      baseUrl: ApiConstants.baseUrl,
      connectTimeout: const Duration(milliseconds: 35000),
      receiveTimeout: const Duration(milliseconds: 35000),
      followRedirects: false,
      validateStatus: (status) => status != null && status <= 500,
    );
  }

  final BaseOptions _dioBaseOptionsForAuth = BaseOptions(
    baseUrl: ApiConstants.baseUrl,
    connectTimeout: const Duration(milliseconds: 35000),
    receiveTimeout: const Duration(milliseconds: 35000),
    followRedirects: false,
    validateStatus: (status) => status != null && status <= 500,
  );

  void setBaseOptionsForAuth({String? lang}) {
    _dioBaseOptions = BaseOptions(
      baseUrl: ApiConstants.baseUrl,
      connectTimeout: const Duration(milliseconds: 35000),
      receiveTimeout: const Duration(milliseconds: 35000),
      headers: <String, dynamic>{
        'Accept-Language': lang,
      },
      followRedirects: false,
      validateStatus: (status) => status != null && status <= 500,
    );
  }

  BaseOptions get dioBaseOptions => _dioBaseOptions;

  BaseOptions get dioBaseOptionsForAuth => _dioBaseOptionsForAuth;

  Dio get dio => Dio(_dioBaseOptions)
    ..interceptors.addAll([
      PrettyDioLogger(
        requestBody: kDebugMode,
        request: kDebugMode,
        requestHeader: kDebugMode,
        responseBody: kDebugMode,
        responseHeader: kDebugMode,
        error: kDebugMode,
      ),
      ErrorHandlerInterceptor()
    ]);

  Dio get dioForAuth => Dio(_dioBaseOptionsForAuth)
    ..interceptors.addAll([
      LogInterceptor(
        requestBody: kDebugMode,
        request: kDebugMode,
        requestHeader: kDebugMode,
        responseBody: kDebugMode,
        responseHeader: kDebugMode,
        error: kDebugMode,
      ),
      ErrorHandlerInterceptor(),
      // CustomInterceptor()
    ]);
}

class ErrorHandlerInterceptor implements Interceptor {
  ErrorHandlerInterceptor._();

  static final _instance = ErrorHandlerInterceptor._();

  factory ErrorHandlerInterceptor() => _instance;

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    handler.next(err);
  }

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) async {
    // if (response.statusCode == 401 && StorageRepository.getString(StorageKeys.REFRESH).isNotEmpty) {
    //   final result = await GlobalRequestRepository().postAndSingle(
    //     endpoint: ApiConstants.refresh,
    //     fromJson: TokenModel.fromJson,
    //     sendToken: false,
    //     data: {
    //       "refresh_token": StorageRepository.getString(StorageKeys.REFRESH),
    //       "token": StorageRepository.getString(StorageKeys.TOKEN)
    //     },
    //   );
    //   if (result.isRight) {
    //     await StorageRepository.putString(StorageKeys.TOKEN, result.right.accessToken);
    //     return handler.resolve(await serviceLocator<DioSettings>().dio.fetch(response.requestOptions
    //       ..headers = {
    //         "Authorization": "Bearer ${result.right.accessToken}",
    //       }));
    //   } else {
    //     return handler.next(response);
    //   }
    // } else if(response.statusCode == 401 && AppRouts.navigatorKey.currentContext != null){
    //   // AppRouts.navigatorKey.currentContext!.read<ShowPopUpBloc>().add(ShowPopUp(message: LocaleKeys.you_are_not_registered.tr(), status: PopStatus.error));
    //   MyFunctions.showCustomBottomSheet(AppRouts.navigatorKey.currentContext!, child: SingInBottomSheet(), title: LocaleKeys.system_login.tr());
    // }
    // handler.next(response);
  }
}
