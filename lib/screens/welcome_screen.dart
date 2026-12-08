import 'package:material_ui/material_ui.dart';
import 'package:photo_manager/photo_manager.dart';

import '../background/backup_worker.dart';
import '../repositories/photo_backup_repository.dart';
import '../services/gallery_service.dart';
import '../widgets/permission_request.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen>
    with WidgetsBindingObserver {
  final _gallery = GalleryService();
  bool _hasGalleryAccess = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _refreshPermissionAndSchedule();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _refreshPermissionAndSchedule();
  }

  Future<void> _refreshPermissionAndSchedule() async {
    final permission = await _gallery.currentPermission();
    if (!mounted) return;
    setState(() => _hasGalleryAccess = permission.hasAccess);
    if (permission.hasAccess) {
      await scheduleGalleryScan();
      await PhotoBackupRepository(gallery: _gallery).scanAuthorizedPhotos();
    }
  }

  Future<void> _requestGalleryPermission() async {
    final permission = await _gallery.requestPermission();
    if (!mounted) return;
    setState(() => _hasGalleryAccess = permission.hasAccess);
    if (permission.hasAccess) {
      await scheduleGalleryScan();
      await PhotoBackupRepository(gallery: _gallery).scanAuthorizedPhotos();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(32),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 96,
                  height: 96,
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.primaryContainer,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.wb_sunny_rounded,
                    size: 48,
                    color: Theme.of(context).colorScheme.onPrimaryContainer,
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  'Miga de Sol',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.headlineMedium
                      ?.copyWith(fontWeight: FontWeight.w700),
                ),
                if (!_hasGalleryAccess) ...[
                  const SizedBox(height: 28),
                  PermissionRequest(onPressed: _requestGalleryPermission),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
