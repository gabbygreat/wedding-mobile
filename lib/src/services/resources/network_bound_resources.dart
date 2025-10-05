import 'package:wedding/src/requests/api_response/api_response.dart';

abstract class NetworkBoundResources {
  Future<T> networkBoundResponse<T>({
    required Future<ApiResponse<T>> fromRemote,
    Future<T> Function(T response)? onRemoteDataFetched,
  }) async {
    final response = await fromRemote;
    onRemoteDataFetched?.call(response.data as T);
    return response.data!;
  }

  Future<String> networkBoundMessageResponse({
    required Future<ApiResponse> fromRemote,
  }) async {
    final response = await fromRemote;

    return response.message;
  }

  Future<List<T>> networkBoundPaginatedResponse<T>({
    required Future<ApiResponse<PaginationData<T>>> fromRemote,
    Future<void> Function(PaginationData<T> response)? onRemoteDataFetched,
  }) async {
    final response = await fromRemote;
    final data = response;
    onRemoteDataFetched?.call(data.data!);
    return data.data!.data;
  }
}
