import 'package:photo_manager/photo_manager.dart';

class GalleryService {
  static const _imagePermission = PermissionRequestOption(
    androidPermission: AndroidPermission(
      type: RequestType.image,
      mediaLocation: false,
    ),
  );

  Future<PermissionState> currentPermission() =>
      PhotoManager.getPermissionState(requestOption: _imagePermission);

  Future<PermissionState> requestPermission() =>
      PhotoManager.requestPermissionExtend(requestOption: _imagePermission);

  Future<List<AssetEntity>> readImages({required int page}) =>
      PhotoManager.getAssetListPaged(
        page: page,
        pageCount: 200,
        type: RequestType.image,
      );
}
