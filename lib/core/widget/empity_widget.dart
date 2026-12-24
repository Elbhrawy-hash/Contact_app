import 'package:flutter/widgets.dart';
import 'package:lottie/lottie.dart';

import '../utils/app_assets.dart';
import '../utils/app_colors.dart';

class EmpityWidget extends StatelessWidget {
  const EmpityWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: .center,
      children: [
        LottieBuilder.asset(AppAssets.emptyList),
        Text("There is No Contacts Added Here",style: TextStyle(
            color: AppColors.gold,
            fontSize: 20,
            fontWeight: .bold
        ),),

      ],
    );
  }
}
