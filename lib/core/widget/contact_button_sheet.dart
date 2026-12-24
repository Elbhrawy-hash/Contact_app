import 'dart:io';

import 'package:contact_app/core/models/contact_model.dart';
import 'package:contact_app/core/utils/app_colors.dart';
import 'package:contact_app/core/utils/app_validators.dart';
import 'package:contact_app/core/widget/button_sheet_headr.dart';
import 'package:contact_app/core/widget/custom_text_form.dart';
import 'package:flutter/material.dart';

class ContactButtonSheet extends StatefulWidget {
  final List<ContactModel> contactList;
  final void Function() oncontatAdd;
  const ContactButtonSheet({super.key, required this.contactList, required this.oncontatAdd});

  @override
  State<ContactButtonSheet> createState() => _ContactButtonSheetState();
}

class _ContactButtonSheetState extends State<ContactButtonSheet> {
  late final TextEditingController _emailController;
  late final TextEditingController _nameController;
  late final TextEditingController _phoneNumberController;
  final ValueNotifier<File?> image=ValueNotifier(null);
  final GlobalKey<FormState> _formKey=GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _emailController=TextEditingController();
    _nameController=TextEditingController();
    _phoneNumberController=TextEditingController();
  }
  @override
  void dispose() {
    _phoneNumberController.dispose();
    _emailController.dispose();
    _nameController.dispose();
    image.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final keyboardHeight = MediaQuery.viewInsetsOf(context).bottom;
    final screenHeight = MediaQuery.sizeOf(context).height;
    final maxSheetHeight = (screenHeight * 0.75 - keyboardHeight)
        .clamp(150.0, double.infinity);

    return ConstrainedBox(
      constraints: BoxConstraints(maxHeight: maxSheetHeight),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(8),
        child: Column(
          mainAxisSize: .min,
          spacing: 16,
          children: [
            ButtonSheetHeader(
              emailController: _emailController,
              nameController: _nameController,
              phoneController: _phoneNumberController,
              imageP: image,
            ),
            Form(
              key: _formKey,
              child: Column(
                spacing: 8,
                children: [
                  CustomTextForm(
                    controller: _nameController,
                    textInputAction: .next,
                    keyboardType: .name,
                    hintText: "Enter User Name ",
                    validator: AppValidators.name,
                  ),
                  CustomTextForm(
                    controller: _emailController,
                    textInputAction: .next,
                    keyboardType: .emailAddress,
                    hintText: "Enter User Email  ",
                    validator: AppValidators.email,
                  ),
                  CustomTextForm(
                    controller: _phoneNumberController,
                    textInputAction: .done,
                    keyboardType: .phone,
                    hintText: "Enter User Phone ",
                    validator: AppValidators.phone,
                  ),
                ],
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                foregroundColor: AppColors.darkBlue,
                backgroundColor: AppColors.gold,
                minimumSize: const Size.fromHeight(56),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  widget.contactList.add(
                    ContactModel(
                      name: _nameController.text.trim(),
                      email: _emailController.text.trim(),
                      phone: _phoneNumberController.text.trim(),
                      image: image.value,
                    ),
                  );
                  widget.oncontatAdd();
                  Navigator.pop(context);
                }
              },
              child: const Text(
                "Enter user",
                style: TextStyle(fontSize: 20, fontWeight: .w400),
              ),
            ),
          ],
        ),
      ),
    );
  }
}