import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

import '../core/utils/app_color.dart';

class EmptyWidgets extends StatelessWidget {
  const EmptyWidgets({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize:MainAxisSize.min,
        children:<Widget> [
          LottieBuilder.asset('assets/animation/empty_list.json'),
          //SizedBox(height: 16,),
          Text('There is No Contacts Added Here',
            style: TextStyle(
                fontSize: 20,
                color: AppColors.SecColor,
                fontWeight: FontWeight.w500
            ),)
        ],),
    );
  }
}
