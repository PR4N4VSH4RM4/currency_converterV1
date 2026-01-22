
import 'package:flutter/material.dart';
class HomePage extends StatefulWidget{

 const HomePage({super.key});

 @override
 State<HomePage> createState() {
   return _HomePageState();
   }

}
class _HomePageState extends State<HomePage>{
  double result = 0;
  TextEditingController textEditingController = TextEditingController();

  @override
  Widget build(BuildContext context){

    
    final border = OutlineInputBorder(
                    borderSide: BorderSide(
                      color: Colors.black,
                      width: 2.0,
                      style: BorderStyle.solid,
                      strokeAlign: BorderSide.strokeAlignCenter,

                    ),
                    borderRadius: BorderRadius.all(Radius.circular(60)),

                  );
    return MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.blueGrey,
        appBar: AppBar(
          backgroundColor: Colors.blueGrey,
          elevation: 0,
          title: Text('USD TO INR'),
          centerTitle: true,
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,

            children: [
              Text('INR ${result.toStringAsFixed(3)}',
              style: TextStyle(
                fontSize: 64,
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255,255,255,255),
              ),),
              Container(
                padding: const EdgeInsets.all(8.0),
                child: TextField(
                  controller: textEditingController,
                  style: TextStyle(
                    color: Colors.black
                  ),
                    decoration: InputDecoration(
                    hintText: 'Please enter the amount in USD',
                    hintStyle: TextStyle(
                      color: Colors.black
                    ),
                    prefixIcon: Icon(Icons.monetization_on_outlined),
                    prefixIconColor: Colors.black,
                    filled: true,
                    fillColor: Colors.white,
                    focusedBorder:border,
                    enabledBorder: border,
                
                  ),
                  keyboardType:TextInputType.numberWithOptions(decimal: true,),
                  
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: ElevatedButton(onPressed:(){
                  
                  setState(() {
                    result = double.parse(textEditingController.text)*81;
                  });
                } ,
                style:ButtonStyle(backgroundColor: WidgetStatePropertyAll(Colors.black),
                elevation: WidgetStatePropertyAll(15),
                foregroundColor: WidgetStatePropertyAll(Colors.white),
                minimumSize: WidgetStatePropertyAll(Size(double.infinity, 50))) ,
                child: Text('Convert') , ),
              )
            ],
          ),
        ),
      )
    );

  }
    
}


  



