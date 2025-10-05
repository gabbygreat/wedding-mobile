import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:wedding/src/src.dart';

part 'network_client.g.dart';

@RestApi()
abstract class QRCodeApiClient {
  factory QRCodeApiClient(
    Dio dio, {
    String baseUrl,
    ParseErrorLogger? errorLogger,
  }) = _QRCodeApiClient;

  /// Generate a new QR code for a phone number
  @POST('api/qr/generate')
  Future<ApiResponse<List<QRCodeDataResponse>>> generateQRCode({
    @Body() required QRCodeListRequest body,
  });

  /// Scan and validate a QR code
  @POST('api/qr/scan')
  Future<ApiResponse<String>> scanQRCode({@Body() required ScanQRCodeRequest body});

  /// Fetch all generated QR codes (with pagination)
  @GET('api/qr/list')
  Future<ApiResponse<PaginationData<QRCodeDataResponse>>> getGeneratedQRCodes({
    @Query('page') required int page,
    @Query('limit') required int limit,
  });
}
