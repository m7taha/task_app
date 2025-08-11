import 'package:flutter/material.dart';
import 'package:mt_test_task/helper/constant/colors_resource.dart';
import 'package:mt_test_task/helper/constant/dimensions_resource.dart';

import '../../../helper/constant/constants_resource.dart';

class CustomSnackbar {
  static void show(
    BuildContext context, {
    required String message,
    Color backgroundColor = Colors.red,
    Color textColor = ColorsResource.WHITE,
    Duration duration = const Duration(
      seconds: ConstantsResource.SNACKBAR_DURATION,
    ),
    SnackBarAction? action,
  }) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();

    final snackBar = SnackBar(
      content: Text(message, style: TextStyle(color: textColor)),
      backgroundColor: backgroundColor,
      duration: duration,
      action: action,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(DimensionsResource.D_8),
      ),
    );

    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }
}
