import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:hive_ce_flutter/hive_ce_flutter.dart';

import 'core/constants/app_constants.dart';
import 'core/service/hive_ce_service.dart';
import 'core/theme/app_theme.dart';
import 'core/utils/snackbar_manager.dart';
import 'features/home/controller/cubit/home_cubit.dart';
import 'routes/routes.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await HiveService.init();

  runApp(BlocProvider(create: (context) => HomeCubit(), child: MyApp()),);
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<Box>(
      valueListenable: settings.listenable(keys: [themeModeKey]),
      builder: (context, value, child) {
        final ThemeMode themeMode =
            ThemeMode.values[value.get(themeModeKey, defaultValue: 0)];

        return MaterialApp.router(
          debugShowCheckedModeBanner: false,
          routerConfig: router,
          scaffoldMessengerKey: Snack.messengerKey,
          title: AppConsts.appName,
          themeMode: themeMode,
          theme: AppThemes.lightThemeData(context),
          darkTheme: AppThemes.darkThemeData(context),
        );
      },
    );
  }
}
