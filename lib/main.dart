import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mt_test_task/businessLogic/bloc/home_bloc.dart';
import 'package:mt_test_task/businessLogic/cubit/navigationBarCubit/navigation_bar_cubit.dart';
import 'package:mt_test_task/presentation/screens/splash/splash_screen.dart';
import 'package:mt_test_task/repository/data_manager.dart';

import 'dataProvider/network/network_api_client.dart';
import 'helper/constant/colors_resource.dart';
import 'helper/constant/constants_resource.dart';
import 'helper/service/network_status_service.dart';

NetworkStatusService networkStatusService = NetworkStatusService();

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  final apiClient = ApiClient();
  final dataManager = DataManager(apiClient);

  runApp(MyApp(dataManager: dataManager));
}

class MyApp extends StatelessWidget {
  final DataManager dataManager;

  const MyApp({super.key, required this.dataManager});

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: ColorsResource.TRANSPARENT_COLOR,
        statusBarBrightness: Brightness.dark,
        statusBarIconBrightness: Brightness.dark,
      ),
    );

    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);

    return ScreenUtilInit(
      minTextAdapt: true,
      splitScreenMode: true,
      designSize: const Size(
        ConstantsResource.DESIGN_WIDTH,
        ConstantsResource.DESIGN_HEIGHT,
      ),
      builder: (context, child) {
        return MultiBlocProvider(
          providers: [
            BlocProvider(create: (_) => NavigationBarCubit()),
            BlocProvider(create: (context) => HomeBloc(dataManager)),
          ],
          child: MaterialApp(
            debugShowCheckedModeBanner: false,
            home: const SplashScreen(),
          ),
        );
      },
    );
  }
}
