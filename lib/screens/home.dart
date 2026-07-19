import 'package:contact_app/core/models/contact_models.dart';
import 'package:contact_app/core/utils/app_assets.dart';
import 'package:contact_app/core/utils/app_color.dart';
import 'package:contact_app/widgets/contactes_bottom.dart';
import 'package:contact_app/widgets/empty_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:lottie/lottie.dart';

import '../widgets/action_bottom.dart';
import '../widgets/contacts_card.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final List<Contact> contacts = [];
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      backgroundColor: AppColors.DarkBlue,
      appBar: AppBar(
        backgroundColor: AppColors.DarkBlue,
        title: SvgPicture.asset(AppImages.logo),
      ),
      body: contacts.isEmpty
          ? const EmptyWidgets()
          : GridView.builder(
              itemCount: contacts.length,
              padding: EdgeInsets.all(16),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: .65,
              ),
              itemBuilder: (context, index) {
                return ContactsCard(
                  contact: contacts[index],
                  removeContact: () => _removeContact(index),
                );
              },
            ),
      floatingActionButton: Visibility(
        visible: contacts.length < 6,
        child: ActionBottom(
          contacts: contacts,
          addContact: _openModalBottomSheet,
          removedContact: _removeLastContact, //contacts: [],
        ),
      ),
    );
  }

  void _removeContact(int index) {
    contacts.removeAt(index);
    setState(() {});
  }

  void _removeLastContact() {
    contacts.removeLast();
    setState(() {});
  }

  void _openModalBottomSheet() {
    showModalBottomSheet(
      backgroundColor: AppColors.DarkBlue,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(40),
          topLeft: Radius.circular(40),
        ),
      ),
      context: context,
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.viewInsetsOf(context).bottom,
          ),
          child: ContactesBottom(
            contacts: contacts,
            onUserAdded: () {
              setState(() {});
            },
          ),
        );
      },
    );
  }
}
