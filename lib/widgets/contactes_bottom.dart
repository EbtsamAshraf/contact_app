import 'dart:io';

import 'package:contact_app/core/utils/app_color.dart';
import 'package:contact_app/core/utils/app_validator.dart';
import 'package:flutter/material.dart';
import '../core/models/contact_models.dart';
import 'bottom_sheets.dart';
import 'custom_txest_form_faild.dart';

class ContactesBottom extends StatefulWidget {
  final List<Contact> contacts;
  final Function onUserAdded;
  const ContactesBottom({
    super.key,
    required this.contacts,
    required this.onUserAdded,
  });

  @override
  State<ContactesBottom> createState() => _ContactesBottomState();
}

class _ContactesBottomState extends State<ContactesBottom> {
  final GlobalKey<FormState> formkey = GlobalKey<FormState>();
  final ValueNotifier<File?> pickedImage = ValueNotifier(null);

  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        spacing: 16,
        mainAxisSize: MainAxisSize.min,
        children: [
          BottomSheets(
            nameControllar: nameController,
            emailControllar: emailController,
            phoneControllar: phoneController,
            pickedImage: pickedImage,
          ),
          Form(
            key: formkey,
            child: Column(
              spacing: 8,
              children: [
                CustomTxestFormFaild(
                  controller: nameController,
                  hintText: 'Enter User Name ',
                  keyboardType: TextInputType.name,
                  textInputAction: TextInputAction.next,
                  validator: (name) => AppValidator.nameValidator(name),
                ),
                CustomTxestFormFaild(
                  controller: emailController,
                  hintText: 'Enter User Email ',
                  keyboardType: TextInputType.name,
                  textInputAction: TextInputAction.next,
                  validator: (email) => AppValidator.emailValidator(email),
                ),
                //  SizedBox(height: 2,),
                CustomTxestFormFaild(
                  controller: phoneController,
                  hintText: 'Enter User Phone ',
                  keyboardType: TextInputType.name,
                  textInputAction: TextInputAction.done,
                  validator: (phone) => AppValidator.phoneValidator(phone),
                ),
              ],
            ),
          ),
          ElevatedButton(
            onPressed: () {
              if (formkey.currentState!.validate()) {
                widget.contacts.add(
                  Contact(
                    name: nameController.text,
                    email: emailController.text,
                    phone: phoneController.text,
                    image: pickedImage.value,
                  ),
                );
                widget.onUserAdded  ();
                Navigator.pop(context);
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.SecColor,
              foregroundColor: AppColors.DarkBlue,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadiusGeometry.circular(16),
              ),
              minimumSize: Size.fromHeight(56),
            ),

            child: Text(
              'Enter User',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.normal),
            ),
          ),
        ],
      ),
    );
  }
}
