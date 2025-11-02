import 'package:flutter/material.dart';

class TransactionForm extends StatelessWidget {
  final TextEditingController dateTEController;
  final TextEditingController titleTEController;
  final TextEditingController descriptionTEController;
  final TextEditingController totalTEController;
  final VoidCallback onPressed;
  final String buttonName;
  final GlobalKey formKey;

  //final String hintText;

  const TransactionForm({
    super.key,
    //required this.hintText,
    required this.dateTEController,
    required this.titleTEController,
    required this.descriptionTEController,
    required this.totalTEController,
    required this.onPressed,
    required this.buttonName,
    required this.formKey,
  });

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Column(
        children: [
          //--------------- Date time -----------
          TextFormField(
            controller: dateTEController,
            decoration: InputDecoration(hintText: "Enter your transation date"),
          ),

          SizedBox(height: 15),

          //--------------- Transaction title  -----------
          TextFormField(
            controller: titleTEController,
            decoration: InputDecoration(hintText: "Enter your title"),
          ),
          SizedBox(height: 15),
          //--------------- Transaction Descrioption  -----------
          TextFormField(
            controller: descriptionTEController,
            decoration: InputDecoration(hintText: "Enter your description"),
          ),
          SizedBox(height: 15),
          //--------------- Transaction total  -----------
          TextFormField(
            controller: totalTEController,
            decoration: InputDecoration(hintText: "Enter yoru Amount"),
          ),

          SizedBox(height: 25),

          SizedBox(
            height: 50,
            width: MediaQuery.of(context).size.width * .70,
            child: ElevatedButton(
              onPressed: onPressed,
              child: Text(buttonName),
            ),
          ),
        ],
      ),
    );
  }
}
