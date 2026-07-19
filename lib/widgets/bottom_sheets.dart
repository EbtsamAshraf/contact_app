import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lottie/lottie.dart';

import '../core/utils/app_color.dart';

class BottomSheets extends StatelessWidget {
  final TextEditingController nameControllar;
  final TextEditingController emailControllar;
  final TextEditingController phoneControllar;
  final ValueNotifier<File?> pickedImage;

  const BottomSheets({
    super.key,
    required this.nameControllar,
    required this.emailControllar,
    required this.phoneControllar,
    required this.pickedImage,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 16,
      children: [
        Expanded(
          flex: 35,
          child: GestureDetector(
            onTap: () async {
              final ImagePicker piker = ImagePicker();
              final XFile? image = await piker.pickImage(
                source: ImageSource.gallery,
              );
              if (image != null) {
                pickedImage.value = File(image.path);
              }
            },
            child: Container(
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.SecColor, width: 1),
                borderRadius: BorderRadius.circular(28),
              ),

              child: ValueListenableBuilder(
                valueListenable: pickedImage,
                builder: (context, image, child) {
                  if (image != null) {
                    return AspectRatio(
                      aspectRatio: 1,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(28),
                        child: Image.file(image, fit: BoxFit.cover),
                      ),
                    );
                  } else {
                    return Lottie.asset('assets/animation/image_picker.json');
                  }
                },
              ),
            ),
          ),
        ),

        Expanded(
          flex: 65,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ValueListenableBuilder(
                valueListenable: nameControllar,
                builder: (context, name, child) {
                  return Text(
                    name.text.isEmpty ? 'User Name' : name.text,
                    style: const TextStyle(
                      fontSize: 16,
                      color: AppColors.SecColor,
                      fontWeight: FontWeight.w500,
                    ),
                  );
                },
              ),
              const Divider(color: AppColors.SecColor),
              ValueListenableBuilder(
                valueListenable: emailControllar,
                builder: (context, name, child) => Text(
                  emailControllar.text.isEmpty
                      ? 'example@email.com'
                      : emailControllar.text,
                  style: const TextStyle(
                    fontSize: 16,
                    color: AppColors.SecColor,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),

              const Divider(color: AppColors.SecColor),
              ValueListenableBuilder(
                valueListenable: phoneControllar,
                builder: (context, name, child) => Text(
                  phoneControllar.text.isEmpty
                      ? '+200000000000'
                      : phoneControllar.text,
                  style: const TextStyle(
                    color: AppColors.SecColor,
                    fontWeight: FontWeight.w500,
                    fontSize: 16,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
