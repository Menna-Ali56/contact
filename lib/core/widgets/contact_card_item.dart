import 'dart:io';

import 'package:contact/core/theme/app_assets.dart';
import 'package:contact/core/theme/app_colors.dart';
import 'package:contact/models/contact_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ContactCardItem extends StatelessWidget {
  ContactCardItem({super.key, required this.contact,required this.onDeleteClicked});
  ContactModel contact;
  Function onDeleteClicked;
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.gold,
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
                  child: Image.file(
                    File(contact.image.path),
                    width:double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                Column(
                  mainAxisAlignment: .end,
                  children: [
                    Row(
                      children: [
                        Container(
                          margin: EdgeInsets.all(8),
                          padding: EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: AppColors.gold,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            contact.name,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: .w500,
                              color: AppColors.darkBlue,
                            ),
                          ),
                        ),
                      ],
                    ),
                    Container(
                      width: double.infinity,
                      decoration: BoxDecoration(color: AppColors.gold),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: .center,

                          children: [
                            Row(
                              mainAxisAlignment: .start,
                              children: [
                                SvgPicture.asset(AppAssets.emailIcon),
                                SizedBox(width: 8),
                                Text(
                                  contact.email,
                                  style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: .w400,
                                    color: AppColors.darkBlue,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 8),
                            Row(
                              mainAxisAlignment: .start,
                              children: [
                                Icon(Icons.call, color: AppColors.darkBlue),
                                SizedBox(width: 8),
                                Text(
                                  contact.phone,
                                  style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: .w400,
                                    color: AppColors.darkBlue,
                                  ),
                                ),
                              ],
                            ),
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                padding: EdgeInsets.symmetric(vertical: 8),
                                foregroundColor:AppColors.white ,
                                backgroundColor: AppColors.red,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8)
                                )
                              ),
                                onPressed:(){
                                onDeleteClicked();

                                },
                                child: Row(
                                  mainAxisAlignment: .center,
                                  children: [
                                    Text(
                                      "Delete",
                                      style: TextStyle(
                                        fontSize: 10,
                                        fontWeight: .w500,
                                      ),
                                    )
                                  ],
                                ))
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
