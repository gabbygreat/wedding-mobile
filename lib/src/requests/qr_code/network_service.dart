import 'package:wedding/src/component/sig_pagination/model/model.dart';
import 'package:wedding/src/src.dart';

abstract class QRCodeApiService extends NetworkBoundResources {
  QRCodeApiService(this._client);

  final QRCodeApiClient _client;

  Future<List<QRCodeDataResponse>> generateQRCode({
    required QRCodeListRequest body,
  });

  Future<String> scanQRCode({required String qrString});

  Future<List<QRCodeDataResponse>> getGeneratedQRCodes({
    required APagination pagination,
  });
}

class DefaultQRCodeApiService extends QRCodeApiService {
  DefaultQRCodeApiService(super.client);

  @override
  Future<List<QRCodeDataResponse>> generateQRCode({
    required QRCodeListRequest body,
  }) async {
    return networkBoundResponse(fromRemote: _client.generateQRCode(body: body));
  }

  @override
  Future<String> scanQRCode({required String qrString}) async {
    return networkBoundMessageResponse(
      fromRemote: _client.scanQRCode(
        body: ScanQRCodeRequest(qrCodeString: qrString),
      ),
    );
  }

  @override
  Future<List<QRCodeDataResponse>> getGeneratedQRCodes({
    required APagination pagination,
  }) async {
    return networkBoundPaginatedResponse(
      fromRemote: _client.getGeneratedQRCodes(
        page: pagination.page,
        limit: pagination.size,
      ),
      onRemoteDataFetched: (response) async {
        pagination.page += 1;
        pagination.total = response.meta.total;
      },
    );
  }
}
