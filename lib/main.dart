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
      //Changed background colors
      backgroundColor: Colors.indigo,
      appBar: AppBar(
        backgroundColor: Colors.indigo,
        title: const Text("Art Gallery Piece #1"),
      ),
      body: Center(
        child: Column(
          //Centering the elements
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Column(
            children: [
              //Image, then Title, then Artist info
              Image.asset('assets/images/starrynight.jpg', width: 700, height:600),
              Text("The Starry Night", style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold)), 
              Text("Vincent van Gogh (1889)", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold))
              ],
            ),

            SizedBox(height: 20),

            //Button to navigate to the second screen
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
              //Image, title, artist details
              Image.asset('assets/images/lastsupper.jpg', width: 700, height:600),
              Text("The Last Supper", style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold)), 
              Text("Leonardo da Vinci (1495-1498)", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold))
            ],

            ),

            SizedBox(height:20), 

            //Two buttons, so I put them in a row so they're side by side
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children:[
                //First button pops the context (goes back to previous screen)
                ElevatedButton(
                  style: ButtonStyle(backgroundColor: WidgetStateProperty.all(Colors.blue)),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: const Text ("Previous", style: TextStyle(fontSize: 20, color: Colors.white)),
                  ),

                SizedBox(width:20),

                //Second button goes further into the app to the third screen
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
  Widget build(BuildContext context){
    return Scaffold(
      backgroundColor: Colors.indigo,
      appBar: AppBar(
        backgroundColor: Colors.indigo,
        title: const Text ("Art Gallery Piece #3"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children:[
            Column(
            children: [
              //Image, title, artist details
              Image.asset('assets/images/thenightwatch.jpg', width: 700, height:600),
              Text("The Night Watch", style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold)), 
              Text("Rembrandt van Rijn (1642)", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold))
            ],

            ),

            SizedBox(height:20), 

            //Same button scheme as before. In a row side by side, first button goes back second button continues forward 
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
                      builder: (context) => FourthScreen(),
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

class FourthScreen extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.indigo,
      appBar: AppBar(
        backgroundColor: Colors.indigo,
        title: const Text("Art Gallery Piece #4"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            //Title, image, artist details. 
            Image.asset('assets/images/theschoolofathens.jpg', width: 700, height:600),
            Text("The School of Athens", style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold)), 
            Text("Raphael (1509-1511)", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),

            SizedBox(height: 20),

            //Since it's the last page, only one button to go to the previous screen.   
            ElevatedButton(
              style: ButtonStyle(backgroundColor: WidgetStateProperty.all(Colors.blue)),
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text("Previous", style: TextStyle(fontSize: 20, color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }
}