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
               child: Row(
                children: [
                  SizedBox(
                    width: 120,
                    child: Card(
                      elevation: 6,
                      child: Container(
                        width: 100,
                        padding: const EdgeInsets.all(12.0),
                        child: Column(
                          children: [
                            Text("3:00",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                        
                            ),
                            ),
                            SizedBox(height: 8,),
                            Icon(Icons.cloud, size: 32,),
                            SizedBox(height: 8,),
                            Text("312.12"
                            
                            ),
                          
                        
                          ],
                        ),
                      ),
                    ),
                    
                  ),
                  SizedBox(
                    width: 120,
                    child: Card(
                      elevation: 6,
                      child: Container(
                        width: 100,
                        padding: const EdgeInsets.all(12.0),
                        child: Column(
                          children: [
                            Text("3:00",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                        
                            ),
                            ),
                            SizedBox(height: 8,),
                            Icon(Icons.cloud, size: 32,),
                            SizedBox(height: 8,),
                            Text("312.12"
                            
                            ),
                          
                        
                          ],
                        ),
                      ),
                    ),
                    
                  ),
                  SizedBox(
                    width: 120,
                    child: Card(
                      elevation: 6,
                      child: Container(
                        width: 100,
                        padding: const EdgeInsets.all(12.0),
                        child: Column(
                          children: [
                            Text("3:00",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                        
                            ),
                            ),
                            SizedBox(height: 8,),
                            Icon(Icons.cloud, size: 32,),
                            SizedBox(height: 8,),
                            Text("312.12"
                            
                            ),
                          
                        
                          ],
                        ),
                      ),
                    ),
                    
                  ),SizedBox(
                    width: 120,
                    child: Card(
                      elevation: 6,
                      child: Container(
                        width: 100,
                        padding: const EdgeInsets.all(12.0),
                        child: Column(
                          children: [
                            Text("3:00",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                        
                            ),
                            ),
                            SizedBox(height: 8,),
                            Icon(Icons.cloud, size: 32,),
                            SizedBox(height: 8,),
                            Text("312.12"
                            
                            ),
                          
                        
                          ],
                        ),
                      ),
                    ),
                    
                  ),SizedBox(
                    width: 120,
                    child: Card(
                      elevation: 6,
                      child: Container(
                        width: 100,
                        padding: const EdgeInsets.all(12.0),
                        child: Column(
                          children: [
                            Text("3:00",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                        
                            ),
                            ),
                            SizedBox(height: 8,),
                            Icon(Icons.cloud, size: 32,),
                            SizedBox(height: 8,),
                            Text("312.12"
                            
                            ),
                          
                        
                          ],
                        ),
                      ),
                    ),
                    
                  ),SizedBox(
                    width: 120,
                    child: Card(
                      elevation: 6,
                      child: Container(
                        width: 100,
                        padding: const EdgeInsets.all(12.0),
                        child: Column(
                          children: [
                            Text("3:00",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                        
                            ),
                            ),
                            SizedBox(height: 8,),
                            Icon(Icons.cloud, size: 32,),
                            SizedBox(height: 8,),
                            Text("312.12"
                            
                            ),
                          
                        
                          ],
                        ),
                      ),
                    ),
                    
                  )
                ],
               ),
             )
             
          ],
        ),
      ),
      
    );
  }
}