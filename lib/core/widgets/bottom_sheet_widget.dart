import 'package:contact/core/theme/app_colors.dart';
import 'package:contact/core/theme/app_strings.dart';
import 'package:contact/core/widgets/custom_text_form_field.dart';
import 'package:contact/core/widgets/input_card_widget.dart';
import 'package:contact/models/contact_model.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class BottomSheetWidget extends StatefulWidget {
  const BottomSheetWidget({super.key});

  @override
  State<BottomSheetWidget> createState() => _BottomSheetWidgetState();
}

class _BottomSheetWidgetState extends State<BottomSheetWidget> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  XFile? selectedImage;


  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          Form(
            key: _formKey,
            child: Container(
              padding: MediaQuery.of(context).viewInsets,
              color: AppColors.darkBlue,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    InputCardWidget(
                      nameController: nameController,
                      emailController: emailController,
                      phoneController: phoneController,
                      onImagePicked:(image){
                        selectedImage=image;
                      } ,
                    ),
                    SizedBox(height: 16),
                    Column(
                      children: [
                        CustomTextFormField(
                          keyBoardType: TextInputType.text,
                          textEditingController: nameController,
                          hintText: AppStrings.nameHintText,
                          validator: (value) {
                            if (value!.isEmpty) {
                              return AppStrings.invalidName;
                            }
                          },
                        ),
                        CustomTextFormField(
                          keyBoardType: TextInputType.text,
                          textEditingController: emailController,
                          hintText: AppStrings.emailHintText,
                          validator: (value) {
                            if (value!.isEmpty) {
                              return 'Please Enter Email';
                            } else if (!RegExp(
                              r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
                            ).hasMatch(value)) {
                              return AppStrings.invalidEmail;
                            }
                            return null;
                          },
                        ),
                        CustomTextFormField(
                          keyBoardType: TextInputType.phone,
                          textEditingController: phoneController,
                          hintText: AppStrings.phoneHintText,
                          validator: (value) {
                            if (value!.isEmpty) {
                              return 'please Enter a number';
                            } else if (value.length != 11) {
                              return AppStrings.invalidPhone;
                            }
                            return null;
                          },
                        ),
                        ElevatedButton(
                          onPressed: () {
                            if (_formKey.currentState!.validate()) {
                              ContactModel.contacts.add(
                                ContactModel(
                                  name: nameController.text,
                                  phone: phoneController.text,
                                  email: emailController.text,
                                  image: selectedImage!,
                                ),
                              );
                           setState(() {

                           });
                           Navigator.pop(context);
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.gold,
                            foregroundColor: AppColors.darkBlue,
                            padding: EdgeInsets.symmetric(
                              horizontal:
                                  MediaQuery.of(context).size.width * 0.04,
                              vertical:
                                  MediaQuery.of(context).size.height * 0.02,
                            ),
                            minimumSize: const Size(double.infinity, 56),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                          child: Text(AppStrings.enterUser),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
