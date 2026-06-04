import 'package:flutter/material.dart'; 

void main() { 
  runApp(const MyApp()); 
} 
class MyApp extends StatelessWidget { 
  const MyApp({super.key}); 
  @override 
  Widget build(BuildContext context) { 
    return MaterialApp( 
      debugShowCheckedModeBanner: false, 
      title: 'Art Gallery', 
      home: MainScreen(), 
    ); 
  } 
}

class MainScreen extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.indigo,
      appBar: AppBar(
        backgroundColor: Colors.indigo,
        title: const Text("Art Gallery Piece #1"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Column(
            children: [
              Image.asset('assets/images/starrynight.jpg', width: 200, height:200),
              Text("Art Piece #1"), 
              Text("Artist Details")
              ],
            ),

            SizedBox(height: 20),

            ElevatedButton(
            style: ButtonStyle(backgroundColor: WidgetStateProperty.all(Colors.blue)),
            onPressed: (){
            Navigator.push(context, MaterialPageRoute(
                      builder: (context) => SecondScreen(),
                    )
            );
          },
          child: const Text('Next', style: TextStyle(fontSize: 20, color: Colors.white)),
        )
          ]
        )
      )
    );
  }
}

class SecondScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context){
    return Scaffold(
      backgroundColor: Colors.indigo,
      appBar: AppBar(
        backgroundColor: Colors.indigo,
        title: const Text ("Art Gallery Piece #2"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children:[
            Column(
            children: [
              Text("Art Piece #2"), 
              Text("Artist Details")
            ],

            ),

            SizedBox(height:20), 

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children:[
                ElevatedButton(
                  style: ButtonStyle(backgroundColor: WidgetStateProperty.all(Colors.blue)),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: const Text ("Previous", style: TextStyle(fontSize: 20, color: Colors.white)),
                  ),

                SizedBox(width:20),

                ElevatedButton(
                  style: ButtonStyle(backgroundColor: WidgetStateProperty.all(Colors.blue)),
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(
                      builder: (context) => ThirdScreen(),
                      ),
                    );
                  },
                  child: const Text("Next", style: TextStyle(fontSize: 20, color: Colors.white)),
                )  
              ],
            ), 
          ], 
        ),
      ),
    );
  }
}

class ThirdScreen extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.indigo,
      appBar: AppBar(
        backgroundColor: Colors.indigo,
        title: const Text("Art Gallery Piece #3"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("Art Piece #3"),
            const Text("More Artist Details"),

            const SizedBox(height: 20),

            ElevatedButton(
              style: ButtonStyle(backgroundColor: WidgetStateProperty.all(Colors.blue)),
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("Previous", style: TextStyle(fontSize: 20, color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }
}