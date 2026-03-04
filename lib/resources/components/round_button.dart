import 'package:flutter/material.dart';
import 'package:getxmvvm/resources/assets/app_fonts.dart';
import 'package:getxmvvm/resources/colors/app_colors.dart';

class RoundButton extends StatelessWidget {
  const RoundButton({
    super.key,
    required this.title,
    required this.onPress,
    this.loading = false,
    this.height = 60,
    this.width = 60,
    this.buttonColor = AppColors.primaryButtonColor,
    this.textColor = AppColors.primaryTextColor,
    this.borderRadius = 30,
  });

  final bool loading;
  final double height, width, borderRadius;
  final String title;
  final VoidCallback onPress;
  final Color buttonColor, textColor;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: InkWell(
        onTap: onPress,
        child: Container(
          width: width,
          height: height,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(borderRadius),
            color: buttonColor,
          ),
          child: loading
              ? Center(child: CircularProgressIndicator())
              : Center(
                  child: Text(
                    title,
                    style: Theme.of(context).textTheme.titleMedium!.copyWith(
                      color: Colors.white,
                    ),
                  ),
                ),
        ),
      ),
    );
  }
}
