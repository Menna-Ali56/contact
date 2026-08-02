import 'dart:io';

import 'package:contact/core/theme/app_assets.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lottie/lottie.dart';

import '../theme/app_colors.dart';

class InputCardWidget extends StatefulWidget {
  const InputCardWidget({
    super.key,
    required this.nameController,
    required this.emailController,
    required this.phoneController, required this.onImagePicked,
  });
  final TextEditingController nameController;
  final TextEditingController emailController;
  final TextEditingController phoneController;
  final ValueChanged<XFile?> onImagePicked;
  @override
  State<InputCardWidget> createState() => _InputCardWidgetState();
}

class _InputCardWidgetState extends State<InputCardWidget> {
  XFile? _pickedImage;
  Future<void> _pickImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      _pickedImage = image;
      setState(() {});
    }
    widget.onImagePicked(image);
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          width: MediaQuery.of(context).size.width * 0.3,
          child: AspectRatio(
            aspectRatio: 1,
            child: InkWell(
              onTap: _pickImage,
              child: Container(
                width: MediaQuery.of(context).size.width * 0.3,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(28),
                  border: Border.all(color: AppColors.gold),
                ),
                clipBehavior: Clip.antiAlias,
                child: _pickedImage == null
                    ? Lottie.asset(AppAnimations.imagePickerAnimation)
                    : Image.file(File(_pickedImage!.path), fit: BoxFit.cover),
              ),
            ),
          ),
        ),
        SizedBox(width: 8),
        Expanded(
          child: Column(
            mainAxisAlignment: .start,
            children: [
              ValueListenableBuilder(
                valueListenable: widget.nameController,
                builder: (context, value, child) =>
                    Text(
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: .w500,
                        color: AppColors.gold
                      ),
                        value.text.isEmpty ? "User Name" : value.text),
              ),
              Divider(color:AppColors.gold),
              ValueListenableBuilder(
                valueListenable: widget.emailController,
                builder: (context, value, child) =>
                    Text(
                        style: TextStyle(
                            fontSize: 16,
                            fontWeight: .w500,
                            color: AppColors.gold
                        ),
                        value.text.isEmpty ? "example@gmail.com" : value.text),
              ),
              Divider(color:AppColors.gold),
              ValueListenableBuilder(
                valueListenable: widget.phoneController,
                builder: (context, value, child) =>
                    Text(
                        style: TextStyle(
                            fontSize: 16,
                            fontWeight: .w500,
                            color: AppColors.gold
                        ),
                        value.text.isEmpty ? "01243678932" : value.text),
              ),
              Divider(color:AppColors.gold),
            ],
          ),
        ),
      ],
    );
  }
}
