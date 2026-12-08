import 'package:material_ui/material_ui.dart';

import 'background/backup_worker.dart';
import 'screens/welcome_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeBackupWorker();
  runApp(const MigaDeSolApp());
}

class MigaDeSolApp extends StatelessWidget {
  const MigaDeSolApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Miga de Sol',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFE0A435),
          brightness: Brightness.light,
          surface: const Color(0xFFFFFCF4),
        ),
        scaffoldBackgroundColor: const Color(0xFFFFFCF4),
        useMaterial3: true,
      ),
      home: const WelcomeScreen(),
    );
  }
}
