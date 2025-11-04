import 'dart:developer';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import '../utils/pref_const.dart';
import 'base_service.dart';

class ApiService extends BaseService {
  late Dio _dio;

  ApiService() {
    BaseOptions options = BaseOptions(
      headers: <String, String>{
        'Accept': 'application/json',
      },
      receiveTimeout: const Duration(seconds: 60),
      connectTimeout: const Duration(seconds: 60),
    );

    _dio = Dio(options);
    _dio.interceptors.add(PrettyDioLogger(
      requestHeader: true,
      requestBody: true,
      responseBody: true,
      responseHeader: true,
      compact: true,
    ));
  }

  @override
  Future getGetResponse(String url, {Map<String, String>? parameters}) async {
    dynamic responseJson;

    Response response;
    try {
      response = await _dio.get(url, queryParameters: parameters);
      responseJson = returnResponse(response);
    } on DioException catch (error) {
      if (error.response != null) {
        responseJson = returnResponse(error.response!);
      } else {
        return {
          "error": true,
          "message": error.message ?? "Unknown error occurred",
          "data": [],
        };
      }
    } on SocketException {
      return {
        "error": true,
        "message": "No internet connection.",
        "data": [],
      };
    } catch (e) {
      if (e is DioException) {
        debugPrint("Response at Repo ${e.response?.data["message"]}");
        return {
          "error": true,
          "message": e.response?.data["message"] ?? "An error occurred",
          "data": [],
        };
      }
      return {
        "error": true,
        "message": "An unexpected error occurred",
        "data": [],
      };
    }
    return responseJson;
  }

  @override
  Future getGetResponseWithData(String url, data) async {
    dynamic responseJson;

    Response response;
    try {
      print('Sending Request');

      response = await _dio.get(url, queryParameters: data);
      print('Response Received');
      responseJson = returnResponse(response);
    } on DioException catch (error) {
      if (error.response != null) {
        responseJson = returnResponse(error.response!);
      } else {
        return {
          "error": true,
          "message": error.message ?? "Unknown error occurred",
          "data": [],
        };
      }
    } on SocketException {
      return {
        "error": true,
        "message": "No internet connection.",
        "data": [],
      };
    } catch (e) {
      if (e is DioException) {
        debugPrint("Response at Repo ${e.response?.data["message"]}");

        return {
          "error": true,
          "message": e.response?.data["message"] ?? "An error occurred",
          "data": [],
        };
      }
      return {
        "error": true,
        "message": "An unexpected error occurred",
        "data": [],
      };
    }
    return responseJson;
  }

  @override
  Future getPostResponse(String url, data) async {
    dynamic responseJson;
    Response response;
    try {
      response = await _dio.post(
        url,
        data: data,
      );
      responseJson = returnResponse(response);
    } on DioException catch (error) {
      if (error.response != null) {
        responseJson = returnResponse(error.response!);
      } else {
        return {
          "error": true,
          "message": error.message ?? "Unknown error occurred",
          "data": [],
        };
      }
    } on SocketException {
      return {
        "error": true,
        "message": "No internet connection.",
        "data": [],
      };
    } catch (e) {
      if (e is DioException) {
        debugPrint("Response at Repo ${e.response?.data["message"]}");
        return {
          "error": true,
          "message": e.response?.data["message"] ?? "An error occurred",
          "data": [],
        };
      }
      return {
        "error": true,
        "message": "An unexpected error occurred",
        "data": [],
      };
    }
    return responseJson;
  }

  @override
  Future getDeleteResponse(
    String url, {
    payloadData = "",
  }) async {
    dynamic responseJson;

    Response? response;
    log(url);
    log(payloadData);

    try {
      response = await _dio.delete(url);
      responseJson = returnResponse(response);
    } on DioException catch (error) {
      if (error.response != null) {
        responseJson = returnResponse(error.response!);
      } else {
        return {
          "error": true,
          "message": error.message ?? "Unknown error occurred",
          "data": [],
        };
      }
    } on SocketException {
      return {
        "error": true,
        "message": "No internet connection.",
        "data": [],
      };
    } catch (e) {
      if (e is DioException) {
        debugPrint("Response at Repo ${e.response?.data["message"]}");
        return {
          "error": true,
          "message": e.response?.data["message"] ?? "An error occurred",
          "data": [],
        };
      }
      return {
        "error": true,
        "message": "An unexpected error occurred",
        "data": [],
      };
    }

    return responseJson;
  }

  @override
  Future getPutResponse(String url, data) async {
    dynamic responseJson;

    Response response;
    try {
      response = await _dio.put(
        url,
        data: data,
      );
      responseJson = returnResponse(response);
    } on DioException catch (error) {
      if (error.response != null) {
        responseJson = returnResponse(error.response!);
      } else {
        return {
          "error": true,
          "message": error.message ?? "Unknown error occurred",
          "data": [],
        };
      }
    } on SocketException {
      return {
        "error": true,
        "message": "No internet connection.",
        "data": [],
      };
    } catch (e) {
      if (e is DioException) {
        return {
          "error": true,
          "message": e.response?.data["message"] ?? "An error occurred",
          "data": [],
        };
      }
      return {
        "error": true,
        "message": "An unexpected error occurred",
        "data": [],
      };
    }
    return responseJson;
  }

  @visibleForTesting
  dynamic returnResponse(Response response) {
    switch (response.statusCode) {
      case 200:
        return response.data;
      case 201:
        return response.data;
      case 400:
        return response.data;
      case 404:
        return {
          "error": true,
          "message": response.data["message"] ?? "Resource not found",
          "data": [],
        };
      case 422:
        return response.data;
      case 401:
        Pref.removeAllValue();
        return response.data;
      case 403:
        Pref.removeAllValue();
        return response.data;
      case 500:
        log("RESPONSE DATA : ${response.data.toString()}");
        return {
          "error": true,
          "message": "Server error occurred",
          "data": [],
        };
      default:
        log("RESPONSE DATA : ${response.data.toString()}");
        return response.data;
    }
  }
}
