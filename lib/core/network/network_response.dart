part of 'network_client.dart';

class NetworkResponse {
  final dynamic responseData;
  final bool isSuccess;
  final int statusCode;
  final String? errorMessage;

  NetworkResponse({
    this.responseData,
    required this.isSuccess,
    required this.statusCode,
    this.errorMessage,
  });
}
