import 'package:contact_app/core/models/contact_model.dart';
import 'package:contact_app/core/utils/app_colors.dart';
import 'package:flutter/material.dart';

class ContactCard extends StatelessWidget {
  final ContactModel contact;
  final VoidCallback  onPressed;
  const ContactCard({super.key, required this.contact, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: AppColors.gold,
      ),
      child: Column(
        children: [
          Expanded(
            child: contact.image == null
                ? Container(color: Colors.white)
                : Image.file(
              contact.image!,
              fit: BoxFit.cover,
              width: double.infinity,
              height: double.infinity,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                Row(
                  spacing: 10,
                  children: [
                    const Icon(Icons.email, color: AppColors.darkBlue),
                    Expanded(
                      child: Text(
                        contact.email,
                        style: const TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 10,
                          color: AppColors.darkBlue,
                        ),
                      ),
                    ),
                  ],
                ),
                Row(
                  spacing: 10,
                  children: [
                    const Icon(Icons.phone, color: AppColors.darkBlue),
                    Expanded(
                      child: Text(
                        contact.phone.startsWith('+') ? contact.phone : "+2${contact.phone}",
                        style: const TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 10,
                          color: AppColors.darkBlue,
                        ),
                      ),
                    ),
                  ],
                ),
               ElevatedButton(
                 style: ElevatedButton.styleFrom(
                   foregroundColor: Colors.white,
                   backgroundColor: Colors.red,
                   minimumSize: Size.fromHeight(36),
                   shape: RoundedRectangleBorder(
                     borderRadius: BorderRadiusGeometry.circular(8)
                   )
                     
                 ),
                   onPressed: onPressed,
                   child: Row(
                     mainAxisAlignment: .center,
                     children: [
                       Icon(Icons.delete),
                       Text("Delete",style: const TextStyle(
                         fontWeight: FontWeight.w500,
                         fontSize: 10,

                       ),),
                     ],
                   )
               )
              ],
            ),
          )
        ],
      ),
    );
  }
}