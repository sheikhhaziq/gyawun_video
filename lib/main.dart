import 'package:flutter/widgets.dart';
import 'package:gyawun_video/app/bootstrap_app.dart';
import 'package:gyawun_video/core/di/service_locator.dart';
import 'package:yaru/yaru.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await YaruWindowTitleBar.ensureInitialized();
  await setupServiceLocator();

  runApp(BootstrapApp());
}
