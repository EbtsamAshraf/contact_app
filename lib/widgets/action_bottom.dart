import 'package:flutter/material.dart';

import '../core/models/contact_models.dart';
import '../core/utils/app_color.dart';

class ActionBottom extends StatelessWidget {
  final VoidCallback addContact;
  final VoidCallback removedContact;
  final List<Contact>  contacts;
  const ActionBottom({super.key, required this.addContact, required this.removedContact, required this.contacts});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Visibility(
          visible: contacts.isNotEmpty ,
          child: FloatingActionButton(
            onPressed:removedContact ,
            backgroundColor: AppColors.Red,
            child: Icon(Icons.delete_rounded, color: Colors.white),
          ),
        ),
        SizedBox(height: 8),
        FloatingActionButton(
          onPressed: addContact,
          backgroundColor: AppColors.SecColor,
          child: Icon(Icons.add_rounded, color: AppColors.DarkBlue),
        ),
      ],
    );
  }
}
