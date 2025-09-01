import 'api_response.dart';
import 'dio_client.dart';

class ApiService {
  final DioClient _dioClient;
  
  ApiService(this._dioClient);
  
  Future<ApiResponse<T>> get<T>(String endpoint, {Map<String, dynamic>? queryParams}) async {
    try {
      final response = await _dioClient.get(endpoint, queryParameters: queryParams);
      return ApiResponse<T>.fromResponse(response);
    } catch (e) {
      return ApiResponse<T>.error(e.toString());
    }
  }
  
  Future<ApiResponse<T>> post<T>(String endpoint, {dynamic data}) async {
    try {
      final response = await _dioClient.post(endpoint, data: data);
      return ApiResponse<T>.fromResponse(response);
    } catch (e) {
      return ApiResponse<T>.error(e.toString());
    }
  }
  
  Future<ApiResponse<T>> put<T>(String endpoint, {dynamic data}) async {
    try {
      final response = await _dioClient.put(endpoint, data: data);
      return ApiResponse<T>.fromResponse(response);
    } catch (e) {
      return ApiResponse<T>.error(e.toString());
    }
  }
  
  Future<ApiResponse<T>> delete<T>(String endpoint) async {
    try {
      final response = await _dioClient.delete(endpoint);
      return ApiResponse<T>.fromResponse(response);
    } catch (e) {
      return ApiResponse<T>.error(e.toString());
    }
  }
}
