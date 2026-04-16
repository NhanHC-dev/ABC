import 'package:flutter/material.dart';

void main() => runApp(const Count());

class Count extends StatelessWidget {
  const Count({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: calCount(),
    );
  }
}

class calCount extends StatefulWidget {
  const calCount({super.key});
  @override
  State<calCount> createState() => _calCountState();
}

class _calCountState extends State<calCount> {
  int a = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("You have pushed the button this many times:"),
            Text("$a",style: TextStyle(fontSize: 32,fontWeight: FontWeight.bold),),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      primary: Colors.purple[50],
                      onPrimary: Colors.black,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15.0),
                      )
                    ),
                    onPressed: (){
                      setState(() {
                        --a;
                      });
                    },
                    child: Icon(Icons.remove),
                  ),
                  height: 60,
                  width: 62,
                ),

                Padding(padding: EdgeInsets.only(right: 80)),
                Container(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        primary: Colors.purple[50],
                        onPrimary: Colors.black,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15.0),
                        )

                    ),
                    onPressed: (){
                      setState(() {
                        ++a;
                      });
                    },
                    child: Icon(Icons.add),
                  ),
                  height: 60,
                  width: 62,
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}

