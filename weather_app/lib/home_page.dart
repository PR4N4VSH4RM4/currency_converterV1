import 'dart:ui';

import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Weather App",
          style: TextStyle(
            fontWeight: FontWeight.bold
            
          ),
        ),
        centerTitle: true,
       actions: [
        IconButton(onPressed: (){},icon: Icon(Icons.refresh),)
       ], 
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
             SizedBox(
              width: double.infinity,
               child: Card(
                elevation: 10,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)
                ), 
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 10,sigmaY: 10),
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        children: [
                          Text("300K" ,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 32,
                            
                             
                          ),
                          ),
                          Icon(
                            Icons.cloud,
                            size: 64,
                            
                          ),
                          Text("Rain" ,style: TextStyle(fontSize: 20),)
                        ],
                      ),
                    ),
                  ),
                ),
     
               ),
             ),
             SizedBox(height: 20,),
             Text("Weather forecast", style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold

             )),
             SizedBox(height: 16,),
             SingleChildScrollView(
              scrollDirection: Axis.horizontal,
               child: Row(
                children: [
                  HourlyForcast(),
                  HourlyForcast(),
                  HourlyForcast(),
                  HourlyForcast(),
                  HourlyForcast(),
                  HourlyForcast(),
               
               
                    
                ],
               ),
             ),
             SizedBox(height: 20,),
             Text("Additional information", style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold

             )),
             SizedBox(height: 8,),
             Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                AddInfo(icon: Icons.water_drop, label: "Humidity", value: "91",),
                AddInfo(icon: Icons.air, label: "Wind Speed", value: "6.1",),
                AddInfo(icon: Icons.beach_access, label:"Pressure" , value: "1000"),



              ],
             )
             
          ],
        ),
      ),
      
    );
  }
}

class AddInfo extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  const AddInfo({
    super.key,
    required this.icon,
    required this.label,
    required this.value,

  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, size: 32,),
        SizedBox(height: 6),
        Text(label),
        SizedBox(height: 6),
        Text(value, style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),),
    
    
    
      ],
    );
  }
}
class HourlyForcast extends StatelessWidget {
  final String time;
  final String temperature;
  final IconData icon;
  const HourlyForcast({super.key,
  required this.time,
  required this.temperature,
  required this.icon,

  });
  

  @override
  Widget build(BuildContext context) {
    return Card(
                    elevation: 6,
                    child: Container(
                      width: 110,
                      padding: const EdgeInsets.all(12.0),
                      child: Column(
                        children: [
                          Text(time,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                      
                          ),
                          ),
                          SizedBox(height: 8,),
                          Icon(icon, size: 32,),
                          SizedBox(height: 8,),
                          Text(temperature
                          
                          ),
                        
                      
                        ],
                      ),
                    ),
                  );
                
  }
}