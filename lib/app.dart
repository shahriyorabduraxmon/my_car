import 'package:flutter/services.dart';
import 'package:my_car/assets/colors/colors.dart';
import 'package:flutter/material.dart';
import 'package:my_car/features/common/navigation/app_routs.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_car/features/main/presentation/controller/bloc/main_bloc.dart';

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => MainBloc()),
      ],
      child: MaterialApp.router(
        title: "my_car",
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: false,
          brightness: Brightness.light,
          visualDensity: VisualDensity.adaptivePlatformDensity,
          appBarTheme: AppBarTheme(
            color: primary,
            systemOverlayStyle: SystemUiOverlayStyle(
              systemNavigationBarColor: primary,
              systemNavigationBarDividerColor: primary,
              systemNavigationBarIconBrightness: Brightness.light,
              systemNavigationBarContrastEnforced: true,
            ),
          ),
          primaryColorDark: primary,
          primaryColor: primary,
          scaffoldBackgroundColor: bgColor,
        ),
        darkTheme: ThemeData(
          useMaterial3: true,
          brightness: Brightness.dark,
          scaffoldBackgroundColor: bgColor,
          visualDensity: VisualDensity.adaptivePlatformDensity,
          appBarTheme: AppBarTheme(
            color: primary,
            systemOverlayStyle: SystemUiOverlayStyle(
              systemNavigationBarColor: primary,
              systemNavigationBarDividerColor: primary,
              systemNavigationBarIconBrightness: Brightness.light,
              systemNavigationBarContrastEnforced: true,
            ),
          ),
          primaryColorDark: primary,
          primaryColor: primary,
        ),
        // builder: (context, child) =>
        //     CustomScreen(
        //       child: child ?? const SizedBox(),
        //     ),
        builder: (context, child) =>
            SafeArea(
              top: false,
              left: false,
              right: false,
              bottom: true,
              child: child ?? SizedBox(),
            ),
        routerConfig: AppRouts.router,
      ),
    );
  }
}


