import 'package:shop_app/core/utils/common/token_storage.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shop_app/features/authentication/presentation/screens/login_screen.dart';

String token = '';

/// Navigator key for code that runs without a BuildContext, such as the
/// network layer reacting to a 401.
final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

void navigateTo(BuildContext context, Widget widget) =>
    Navigator.push(context, MaterialPageRoute(builder: (context) => widget));

void navigateAndRemove(BuildContext context, Widget widget) => Navigator.pushAndRemoveUntil(
    context, MaterialPageRoute(builder: (context) => widget) ,(route) => false);

void customSnakeBar({
  required BuildContext context,
  required Widget widget,
  Color? backgroundColor,
}) =>
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: widget,
      backgroundColor: backgroundColor,
    ));




Widget customAlertDialog({
  Widget? title,
  Widget? content,
  List<Widget>? actions,
  Color? backgroundColor,
  TextStyle? contentStyle,
}) =>
    AlertDialog(
      title: title,
      content: content,
      actions: actions,
      backgroundColor: backgroundColor,
      contentTextStyle: contentStyle,
    );


void signOut(BuildContext context)
{
  TokenStorage.delete().then((_)
  {
    if (!context.mounted) return;
    token = '';
    navigateAndRemove(context, LoginScreen());
  });

}