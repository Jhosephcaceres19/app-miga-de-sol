import 'package:flutter/widgets.dart';
import 'package:workmanager/workmanager.dart';

import '../core/app_constants.dart';
import '../repositories/photo_backup_repository.dart';

@pragma('vm:entry-point')
void callbackDispatcher() {
  Workmanager().executeTask((task, inputData) async {
    WidgetsFlutterBinding.ensureInitialized();
    if (task != AppConstants.workerTaskName) return true;

    try {
      await PhotoBackupRepository().scanAuthorizedPhotos();
      return true;
    } catch (_) {
      // WorkManager retries failed work according to its platform policy.
      return false;
    }
  });
}

Future<void> initializeBackupWorker() async {
  await Workmanager().initialize(callbackDispatcher);
}

Future<void> scheduleGalleryScan() => Workmanager().registerPeriodicTask(
  AppConstants.workerUniqueName,
  AppConstants.workerTaskName,
  frequency: AppConstants.scanInterval,
  existingWorkPolicy: ExistingPeriodicWorkPolicy.update,
  backoffPolicy: BackoffPolicy.exponential,
  backoffPolicyDelay: const Duration(minutes: 10),
);
