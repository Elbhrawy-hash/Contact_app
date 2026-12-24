import 'package:contact_app/core/models/contact_model.dart';
import 'package:contact_app/core/utils/app_assets.dart';
import 'package:contact_app/core/utils/app_colors.dart';
import 'package:contact_app/core/widget/contact_button_sheet.dart';
import 'package:contact_app/core/widget/contant_card.dart';
import 'package:contact_app/core/widget/empity_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:lottie/lottie.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<ContactModel>contactList=[];
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        backgroundColor: AppColors.darkBlue,
        appBar: AppBar(
          backgroundColor: AppColors.darkBlue,
          title:  SvgPicture.asset(AppAssets.routLogo),
        ),
        body:contactList.isEmpty? EmpityWidget():
       Padding(
         padding: const EdgeInsets.all(16.0),
         child: GridView.builder(
             gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(

                 crossAxisCount: 2,
               crossAxisSpacing: 14,
               mainAxisSpacing: 14,
               childAspectRatio: .6,
             ), itemBuilder: (context, index) {
               return ContactCard(
                 contact: contactList[index],
                 onPressed:() =>_deleteItemByIndex(index) ,
               );
             },
           itemCount: contactList.length,
         ),
       ),
      floatingActionButton: Column(
        mainAxisAlignment: .end,
        spacing: 8,
        children: [
          FloatingActionButton(
            onPressed:_deleteLast ,
            foregroundColor: Colors.white,
            backgroundColor: Colors.red,
            child: Icon(Icons.delete,size: 26,),

          ),
          FloatingActionButton(
             onPressed: _openButtonSheet,
              foregroundColor: AppColors.darkBlue,
              backgroundColor: AppColors.gold,
              child: Icon(Icons.add,size: 26,),

          ),

        ],
      ),

      ),

    );
  }
  void _deleteItemByIndex(int index){
    contactList.removeAt(index);
    setState(() {

    });
  }
  void _deleteLast(){
    if (contactList.isEmpty) return;
    setState(() {
      contactList.removeLast();
    });
  }
  void _openButtonSheet(){
    showModalBottomSheet(
      backgroundColor: AppColors.darkBlue,
      isScrollControlled: true,
      context: context, builder: (context) => Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
        child: ContactButtonSheet(
          contactList: contactList,
          oncontatAdd: () {
            setState(() {

            });
          },
        ),
      ),);
  }
}
