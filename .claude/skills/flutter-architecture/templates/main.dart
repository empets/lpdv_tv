import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:{{package}}/config/env.dart';
import 'package:{{package}}/core/bloc/bloc_observer.dart';
import 'package:{{package}}/core/injection/injection_container.dart';
import 'package:{{package}}/my_app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  AppConfig.setup(Environment.development);
  await configureDependencies();
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  Bloc.observer = const SimpleBlocObserver();
  runApp(const MyApp());
}
