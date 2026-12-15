import 'package:material_ui/material_ui.dart';

import 'screens/library_app.dart';
import 'services/app_dependencies.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final dependencies = await AppDependencies.create();
  runApp(LibraryApp(dependencies: dependencies));
}
