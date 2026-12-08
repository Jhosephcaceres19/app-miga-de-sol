import 'package:photo_manager/photo_manager.dart';
import 'package:sqflite/sqflite.dart';

import '../core/app_constants.dart';
import '../database/app_database.dart';
import '../models/photo_queue_item.dart';
import '../services/gallery_service.dart';

/// Discovers authorized gallery images and stores them in a durable local queue.
/// Remote delivery is deliberately absent until owner-authorized Drive OAuth exists.
class PhotoBackupRepository {
  PhotoBackupRepository({GalleryService? gallery})
    : _gallery = gallery ?? GalleryService();

  final GalleryService _gallery;

  Future<void> scanAuthorizedPhotos() async {
    final permission = await _gallery.currentPermission();
    if (!permission.hasAccess) return;

    final database = await AppDatabase.instance.database;
    var page = 0;
    while (true) {
      final assets = await _gallery.readImages(page: page);
      if (assets.isEmpty) break;

      final batch = database.batch();
      for (final asset in assets) {
        batch.insert(
          'photo_queue',
          PhotoQueueItem(
            assetId: asset.id,
            fileName: asset.title ?? asset.id,
            createdAt: asset.createDateTime,
            mimeType: asset.mimeType,
          ).toMap(),
          conflictAlgorithm: ConflictAlgorithm.ignore,
        );
      }
      await batch.commit(noResult: true);
      if (assets.length < AppConstants.galleryPageSize) break;
      page++;
    }
  }
}
