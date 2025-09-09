
import 'package:flutter/material.dart';

import '../../utils/AppColors.dart';
import '../../utils/AppStyle.dart';

class CustomElevatedButton extends StatelessWidget {
  void Function()? onPressed ;
  String textButton;
  Color? buttonColor;
  CustomElevatedButton({required this.onPressed,required this.textButton ,this.buttonColor});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return ElevatedButton(
        style: ElevatedButton.styleFrom(
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            padding: EdgeInsets.symmetric(
                vertical: height * .02, horizontal: width * .08),
            backgroundColor:buttonColor ?? AppColors.primarylight),
        onPressed: onPressed,
        child: Row(mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              textButton,
              style: AppStyle.bold20White,
            ),

          ],
        ));
  }
}
