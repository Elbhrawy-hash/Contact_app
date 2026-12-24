import 'dart:io';

import 'package:contact_app/core/utils/app_assets.dart';
import 'package:contact_app/core/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lottie/lottie.dart';

class ButtonSheetHeader extends StatelessWidget {
  final TextEditingController nameController;
  final TextEditingController emailController;
  final TextEditingController phoneController;
  final ValueNotifier<File?>imageP;
  const ButtonSheetHeader({super.key, required this.nameController, required this.emailController, required this.phoneController, required this.imageP});

  @override
  Widget build(BuildContext context) {
    return  Row(
      spacing: 16,
      children: [
        Expanded(
          flex: 3,
          child: Container(
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
                borderRadius: BorderRadiusGeometry.circular(28),
                border: Border.all(color: AppColors.gold,width: 2)
            ),
            child: GestureDetector(
              onTap: () async {
               final ImagePicker imagePicker=ImagePicker();
               final image=await imagePicker.pickImage(source: .gallery);
               if (image!=null){
                 imageP.value=File(image.path);
               }
              },
                child: ValueListenableBuilder(
                  valueListenable: imageP,
                    builder: (context, image, child) {
                      return image==null? LottieBuilder.asset(AppAssets.imagePicker):
                      AspectRatio(
                        aspectRatio: 1,
                          child: ClipRRect(borderRadius: BorderRadiusGeometry.circular(28),
                              child: Image.file(image,fit: .cover,)));
                    },
                )
            )
          ),
        ),
        Expanded(
            flex: 7,
            child: Column(
              children: [
                ValueListenableBuilder(

                    valueListenable: nameController,
                    builder: (BuildContext context, value, Widget? child) {
                      return Text(
                        nameController.text.isEmpty?
                        "User Name":nameController.text,
                        style: TextStyle(fontWeight:.w500,fontSize: 16,color: AppColors.gold));
                    },
                ),

                Divider(color: AppColors.gold,thickness: 2,),
                ValueListenableBuilder(

                  valueListenable: emailController,
                  builder: (BuildContext context, value, Widget? child) {
                    return Text(
                      emailController.text.isEmpty?
                      "example@email.com":emailController.text,
                      style: TextStyle(fontWeight:.w500,fontSize: 16,color: AppColors.gold),);
                      },
                ),
                Divider(color: AppColors.gold,thickness: 2,),
                ValueListenableBuilder(
                  valueListenable: phoneController,
                  builder: (BuildContext context, value, Widget? child) {
                    return
                    Text(
                      phoneController.text.isEmpty?
                      "+200000000000":phoneController.text,
                      style: TextStyle(fontWeight:.w500,fontSize: 16,color: AppColors.gold),);
                    },
                )

              ],
            )),
      ],
    );
  }
}
