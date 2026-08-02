import 'package:contact/core/theme/app_assets.dart';
import 'package:contact/core/theme/app_colors.dart';
import 'package:contact/core/theme/app_strings.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class EmptyListWidget extends StatelessWidget {
  const EmptyListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        mainAxisAlignment: .center,
        crossAxisAlignment: .center,
        children: [
          Lottie.asset(AppAnimations.emptyListAnumation),
          Text(AppStrings.noContacts,style: TextStyle(
            color:AppColors.gold,
            fontSize: 20,
            fontWeight: FontWeight.w500
          ),)

        ],
      ),
    );
  }
}
