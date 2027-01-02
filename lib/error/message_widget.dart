import 'package:another_flushbar/flushbar.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movegui_core/consts/app_colors.dart';

class MessageWidget {
  static Future<dynamic> errorMessage({
    required BuildContext context,
    required String title,
    required String message,
    Icon? icon,
    FlushbarPosition? flushbarPosition,
  }) {
    return Flushbar(
      title: title,
      message: message,
      icon: icon ?? Icon(Icons.error, size: 28.0, color: AppColors.onPrimary),
      duration: Duration(seconds: 3),
      flushbarPosition: flushbarPosition ?? FlushbarPosition.BOTTOM,
      messageColor: AppColors.onPrimary,
      backgroundColor: AppColors.error,
    ).show(context);
  }

  static Future<dynamic> successMessage({
    required BuildContext context,
    required String title,
    required String message,
    Icon? icon,
    FlushbarPosition? flushbarPosition,
  }) {
    return Flushbar(
      title: title,
      message: message,
      icon:
          icon ??
          Icon(Icons.check_circle, size: 28.0, color: AppColors.onPrimary),
      duration: Duration(seconds: 3),
      flushbarPosition: flushbarPosition ?? FlushbarPosition.TOP,
      messageColor: AppColors.onPrimary,
      backgroundColor: AppColors.success,
    ).show(context);
  }
}
