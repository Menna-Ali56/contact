import 'package:contact/core/theme/app_assets.dart';
import 'package:contact/core/widgets/contact_card_item.dart';
import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/bottom_sheet_widget.dart';
import '../../core/widgets/empty_list_widget.dart';
import '../../models/contact_model.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBlue,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: .start,
            children: [
              Image.asset(AppAssets.routeTitle),
              ContactModel.contacts.isEmpty
                  ? EmptyListWidget()
                  : Expanded(
                      child: GridView.builder(
                        padding: EdgeInsets.all(16),

                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisSpacing: 16,
                          crossAxisSpacing: 16,
                          childAspectRatio: 0.7,
                        ),
                        itemCount: ContactModel.contacts.length,
                        itemBuilder: (context, index) => ContactCardItem(
                          contact: ContactModel.contacts[index],
                          onDeleteClicked: () {
                            ContactModel.contacts.removeAt(index);
                            setState(() {});
                          },
                        ),
                      ),
                    ),
            ],
          ),
        ),
      ),

      floatingActionButton: Column(
        mainAxisAlignment: .end,
        children: [
          Visibility(
            visible: ContactModel.contacts.isNotEmpty,
            child: FloatingActionButton(
              backgroundColor: AppColors.red,
              foregroundColor: AppColors.white,
              child: Icon(Icons.delete),
              onPressed: () {
                ContactModel.contacts.removeLast;
                setState(() {

                });
              },
            ),
          ),
          SizedBox(height: 8),
          Visibility(
            visible: ContactModel.contacts.length <= 6,
            child: FloatingActionButton(
              backgroundColor: AppColors.gold,
              foregroundColor: AppColors.darkBlue,
              child: Icon(Icons.add),
              onPressed: () {
                _showModalBottomSheet();
              },
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _showModalBottomSheet() async {
    await showModalBottomSheet(
      backgroundColor: AppColors.darkBlue,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(40),
          topRight: Radius.circular(40),
        ),
      ),
      context: context,
      builder: (context) => BottomSheetWidget(),
    );
    setState(() {});
  }
}
