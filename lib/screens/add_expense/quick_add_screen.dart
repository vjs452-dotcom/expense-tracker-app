
import 'package:flutter/material.dart';
import '../../core/constants/categories.dart';
import '../../core/constants/payment_methods.dart';

class QuickAddScreen extends StatefulWidget{
  const QuickAddScreen({super.key});

  @override
  State<QuickAddScreen> createState()=>_QuickAddScreenState();
}

class _QuickAddScreenState extends State<QuickAddScreen>{

  final amountController=TextEditingController();
  final descController=TextEditingController();

  String category="Miscellaneous";
  String payment="UPI";

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar:AppBar(title:const Text("Quick Add Expense")),
      body:Padding(
        padding:const EdgeInsets.all(16),
        child:Column(
          children:[

            TextField(
              controller:amountController,
              keyboardType:TextInputType.number,
              decoration:const InputDecoration(labelText:"Amount"),
            ),

            TextField(
              controller:descController,
              decoration:const InputDecoration(labelText:"Description"),
            ),

            DropdownButtonFormField(
              value:category,
              items:defaultCategories
              .map((c)=>DropdownMenuItem(value:c,child:Text(c)))
              .toList(),
              onChanged:(v){setState((){category=v!;});},
            ),

            DropdownButtonFormField(
              value:payment,
              items:paymentMethods
              .map((p)=>DropdownMenuItem(value:p,child:Text(p)))
              .toList(),
              onChanged:(v){setState((){payment=v!;});},
            ),

            const SizedBox(height:20),

            ElevatedButton(
              onPressed:(){},
              child:const Text("Save Expense")
            )

          ]
        )
      )
    );
  }
}
