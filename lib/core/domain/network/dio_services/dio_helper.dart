import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import '../../../data/data_sources/local.dart';
import '../../api/api_config.dart';

class DioHelper {
  static final DioHelper _instance = DioHelper._internal();

  static late Dio _dio;
  //static String? _token;
  static String? _accessToken;
  static String? _refreshToken;

  DioHelper._internal() {
    init();
  }

  static Future<void> init() async {
    _dio = Dio();
    // if (HiveService.authBox!.get('token') != null) {
    //   _token = HiveService.authBox!.get('token');
    // }
    if (HiveService.authBox!.get('access_token') != null) {
      _accessToken = HiveService.authBox!.get('access_token');
      _refreshToken = HiveService.authBox!.get('refresh_token');
    }

    _initApiClient();
  }

  factory DioHelper() {
    return _instance;
  }

  static void _initApiClient() {
    // if (_token != null) {
    //   _dio.options.headers["Authorization"] = "Bearer $_token";
    // }
    if (_accessToken != null) {
      _dio.options.headers["Authorization"] = "Bearer $_accessToken";
    }

    _dio.options.headers['Accept'] = 'application/json';
    _dio.options.baseUrl = ApiConfig.baseUrl;
    _dio.options.responseType = ResponseType.plain;
    _dio.options.connectTimeout = const Duration(seconds: 30);
    _dio.interceptors.add(PrettyDioLogger(
        requestHeader: true,
        requestBody: true,
        responseBody: true,
        responseHeader: false,
        error: true,
        compact: true,
        maxWidth: 90));
    _dio.interceptors
        .add(InterceptorsWrapper(onRequest: (options, handler) async {
      if (_accessToken != null) {
        options.headers["Authorization"] = "Bearer $_accessToken";
      }
      return handler.next(options);
    }, onError: (error, handler) async {
      try {
        if (error.response?.statusCode == 401 &&
            !error.requestOptions.path.contains('refresh') &&
            _refreshToken != null) {
          await refreshAccessToken();
          // final responseBody = await post(ApiConfig.refreshToken,
          //     body: {'refreshToken': CacheHelper.getString('refresh-token')});
          //setTokenHeader();
          // final Map<String, dynamic> jsonBody = jsonDecode(responseBody);
          // await setToken(jsonBody['accessToken']);
          final response = await _dio.request(
            error.requestOptions.path,
            cancelToken: error.requestOptions.cancelToken,
            data: error.requestOptions.data,
            onReceiveProgress: error.requestOptions.onReceiveProgress,
            onSendProgress: error.requestOptions.onSendProgress,
            queryParameters: error.requestOptions.queryParameters,
          );
          handler.resolve(response);
        } else {
          return handler.next(error);
        }
      } catch (e) {
        removeTokens();
        return handler.next(error);
      }
    }));
  }

  static Future<void> refreshAccessToken() async {
    try {
      final response = await _dio.post(
        ApiConfig.refreshToken,
        data: {
          "refresh_token": _refreshToken,
        },
      );

      final Map<String, dynamic> data = jsonDecode(response.data);
      if (data['success'] == true) {
        await setTokens(
          accessToken: data['data']['access_token'],
          refreshToken: data['data']['refresh_token'],
        );
        print('Access token refreshed successfully');
      } else {
        throw Exception('Failed to refresh access token');
      }
    } catch (e) {
      print('Error refreshing token: $e');
      throw e;
    }
  }

  static bool get isLoggedIn {
    return _refreshToken != null;
  }

  static Future<void> setTokens({
    required String accessToken,
    required String refreshToken,
  }) async {
    HiveService.authBox!.put('access_token', accessToken);
    HiveService.authBox!.put('refresh_token', refreshToken);
    _accessToken = accessToken;
    _refreshToken = refreshToken;
    _dio.options.headers["Authorization"] = "Bearer $accessToken";
    print('Tokens set successfully');
  }

  // static Future<void> setTokenHeader() async {
  //   _dio.options.headers["Authorization"] = "Bearer $_token";
  //   print('Access token set');
  // }

  static void removeTokens() {
    HiveService.authBox!.delete('access_token');
    HiveService.authBox!.delete('refresh_token');
    _accessToken = null;
    _refreshToken = null;
    _dio.options.headers["Authorization"] = null;
    print('Tokens removed');
  }

  static void setLanguage({required String lang}) {
    _dio.options.headers["Accept-Language"] = lang;
  }

  Dio get dio => _dio;
}
