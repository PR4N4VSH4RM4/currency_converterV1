import 'dart:convert';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:weather_app/apikey.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  double temp = 0;


  
  Future<Map<String,dynamic>> getCurrentWeather() async{
    try{
    String cityname = "Muzaffarnagar";
    final res = await http.get(
      Uri.parse('https://api.openweathermap.org/data/2.5/forecast?q=$cityname&APPID=$apikey')
    );

    final data  = jsonDecode(res.body);
    if(data['cod']!= '200'){
      throw 'unexpected error';
    }
    return data;

    
      }catch(e){
        throw e.toString();
      }
    }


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
      body: FutureBuilder(
        future: getCurrentWeather() ,
        builder:(context, snapshot) {
          if(snapshot.connectionState == ConnectionState.waiting){
            return Center(child: CircularProgressIndicator.adaptive());
          }
          if(snapshot.hasError){
            return Text(snapshot.error.toString());
          }
          final data = snapshot.data!; 
          final currenttemp = data['list'][0]['main']['temp'];
          final currentsky = data['list'][0]['weather'][0]['main']; 
          final currentPressure = data['list'][0]['main']['pressure'];
          final currentwindspeed = data['list'][0]['wind']['speed'];
          final currenthumidity = data['list'][0]['main']['humidity'];

          return Padding(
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
                            Text("$currenttemp k " ,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 32,
                              
                               
                            ),
                            ),
                            Icon(
                              currentsky == 'Clouds'|| currentsky == 'Rain' ? Icons.cloud : Icons.sunny,
                              size: 64,
                              
                            ),
                            Text(currentsky ,style: TextStyle(fontSize: 20),)
                          ],
                        ),
                      ),
                    ),
                  ),
             
                 ),
               ),
               SizedBox(height: 20,),
               Text("Hourly forecast", style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold
        
               )),
               SizedBox(height: 16,),
               SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                 child: Row(
                  children: [
                    for(int i = 0; i<5; i++)
                      HourlyForcast(
                        time: data['list'][i+1]['dt'].toString(),
                        icon:  data['list'][0]['weather'][0]['main'] == 'Clouds' || data['list'][0]['weather'][0]['main']  == 'Rain' ? Icons.cloud : Icons.sunny ,
                        temperature: data['list'][i+1]['main']['temp'].toString(),

                      ),
 
                  ],
                 ),
               ),
              // ListView.builder(itemCount: 5,
              // itemBuilder: (context, index) {
              //   final HourlyForcast = data['list'][index+1];
              //   final 

              // },
              // ),
               SizedBox(height: 20,),
               Text("Additional information", style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold
        
               )),
               SizedBox(height: 8,),
               Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  AddInfo(icon: Icons.water_drop, label: "Humidity", value: currenthumidity.toString(),),
                  AddInfo(icon: Icons.air, label: "Wind Speed", value: currentwindspeed.toString(),),
                  AddInfo(icon: Icons.beach_access, label:"Pressure" , value:currentPressure.toString() ),
        
        
        
                ],
               )
               
            ],
          ),
        );
        },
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