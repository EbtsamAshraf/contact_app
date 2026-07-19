import 'package:contact_app/core/models/contact_models.dart';
import 'package:contact_app/core/utils/app_assets.dart';
import 'package:contact_app/core/utils/app_color.dart';
import 'package:flutter/material.dart';

class ContactsCard extends StatelessWidget {
  final Contact contact;
  final VoidCallback removeContact;
  const ContactsCard({super.key, required this.contact, required this.removeContact});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.SecColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Expanded(
            child: Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.only(
                    topRight: Radius.circular(16),
                    topLeft: Radius.circular(16),
                  ),
                  child: contact.image == null
                      ? Image.asset(
                          AppImages.emptyImage,
                          fit: BoxFit.cover,
                          width: double.infinity,
                        )
                      : Image.file(
                          contact.image!,
                          fit: BoxFit.cover,
                          width: double.infinity,
                        ),
                ),
                Align(
                  alignment: Alignment.bottomLeft,
                  child: Container(
                    padding: EdgeInsets.all(8),
                    margin: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppColors.SecColor,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Text(contact.name,style: TextStyle(
                      fontSize: 14,
                      color: AppColors.DarkBlue,
                      fontWeight: FontWeight.w500,

                    ),),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              spacing: 4,
              children: [
                Row(
                  spacing: 8,
                  children: [
                    Icon(Icons.email_rounded, color: AppColors.DarkBlue),
                  ],
                ),
                Text(
                  contact.email,
                  style: TextStyle(
                    fontSize: 10,
                    color: AppColors.DarkBlue,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          Row(
            spacing: 8,
            children: [
              Icon(Icons.phone_in_talk, color: AppColors.DarkBlue),
              Text(
                ' +2${contact.phone}',
                style: TextStyle(
                  fontSize: 10,
                  color: AppColors.DarkBlue,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          ElevatedButton(
            onPressed: removeContact ,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.Red,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadiusGeometry.circular(6),
              ),
              minimumSize: Size.fromHeight(32),
            ),
            child: Row(
              spacing: 8,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.delete_rounded),
                Text(
                  'Delete',
                  style: TextStyle(fontSize: 10, fontWeight: FontWeight.w500),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
