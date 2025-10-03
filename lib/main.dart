import 'package:zoom_boom/core/config/environment_config.dart';
import 'package:zoom_boom/features/app/app_runner/logic/app_runner.dart';

void main(
  List<String> args,
  EnvConfig env,
) =>
    const AppRunner().initializeAndRun(env);
