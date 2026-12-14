import 'package:shop_app/core/utils/common/token_storage.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shop_app/core/services/services_locator.dart';
import 'package:shop_app/core/theme/light_theme.dart';
import 'package:shop_app/core/utils/common/app_string.dart';
import 'package:shop_app/core/utils/common/constant.dart';
import 'package:shop_app/core/utils/common/shared_pref.dart';
import 'package:shop_app/features/authentication/presentation/screens/login_screen.dart';
import 'package:shop_app/features/home_data/presentation/screens/bottom_nav_screen.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  ServicesLocator().init();
  await PreferenceUtils.init();
  await ScreenUtil.ensureScreenSize();

  Widget widget;
  token = await TokenStorage.read();

  (token == '') ? widget = LoginScreen() : widget = const BottomNavScreen(currentIndex: null,);

  runApp(MyApp(
    startWidget: widget,
  ));
}

class MyApp extends StatelessWidget {
  final Widget? startWidget;

  const MyApp({super.key, this.startWidget});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(428, 926),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (BuildContext context, Widget? child) {
        return MaterialApp(
          title: AppString.appName,
          navigatorKey: navigatorKey,
          debugShowCheckedModeBanner: false,
          theme: lightTheme,
          home: startWidget,



        );
      },
    );
  }
}