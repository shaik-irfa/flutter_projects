import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    home: Petcard(),
  ));
}

class Petcard extends StatefulWidget {
  const Petcard({super.key});

  @override
  State<Petcard> createState() => _PetcardState();
}

class _PetcardState extends State<Petcard> {

  int petAge = 2;
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE8F5E9),
      appBar: AppBar(
        title: Text("Pet ID Card",
        style: TextStyle(
      color: Colors.white,
      fontWeight: FontWeight.w900, 
      fontSize: 22, 
      letterSpacing: 1.2, 
    ),
    ),
        centerTitle: true,
        backgroundColor: const Color(0xFF2E7D32),
        elevation: 0.0,

    ),
    floatingActionButton: FloatingActionButton(onPressed: (){
      setState(() {
        petAge += 1;
      });
    },
    child: Icon(Icons.add),
    backgroundColor: Color(0xFF2E7D32)),
    body:Padding(padding: EdgeInsetsGeometry.fromLTRB(30.0, 40.0, 30.0, 0.0),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Center(
          child: CircleAvatar(
            backgroundImage: NetworkImage("https://www.bubblypet.com/wp-content/uploads/2022/07/Grey-Persian-cat-standing-on-grass-and-looking-back.jpg"),
            radius: 120.0,),
        ),
          Divider(
            height: 100.0,
            color: Color(0xFF1B5E20),
            thickness: 0.5,
          ),

        Text("NAME:-",
        style: TextStyle(
          color: Color(0xFF388E3C),
          letterSpacing: 2.0,
          )
          ),
        SizedBox(height: 10.0),

           Text("Bella",
        style: TextStyle(
          color: Color(0xFF1B5E20),
          letterSpacing: 2.0,
          fontSize: 28.0,
          fontWeight: FontWeight.bold,
          )
          ),
          SizedBox(height: 30.0),

          Text("Breed:-",
        style: TextStyle(
          color: Color(0xFF388E3C),
          letterSpacing: 2.0,
          )
          ),
        SizedBox(height: 10.0),

           Text("Persian",
        style: TextStyle(
          color: Color(0xFF1B5E20),
          letterSpacing: 2.0,
          fontSize: 28.0,
          fontWeight: FontWeight.bold,
          )
          ),
          SizedBox(height: 30.0),

          Text("Age:-",
        style: TextStyle(
          color:  Color(0xFF388E3C),
          letterSpacing: 2.0,
          )
          ),
        SizedBox(height: 10.0),

           Text('$petAge ',
        style: TextStyle(
          color:Color(0xFF1B5E20),
          letterSpacing: 2.0,
          fontSize: 28.0,
          fontWeight: FontWeight.bold,
          )
          ),
          SizedBox(height: 50.0),
          Row(
            children: [
              Icon(
                Icons.email,
                color: Color(0xFF66BB6A),
              ),
              SizedBox(width: 10.0),
              Text("Persiancats@gmail.com",
              style: TextStyle(
                color: Color(0xFF1B5E20),
                fontSize: 18.0,
                letterSpacing: 1.0,
              )
          )],
          )
      ],

    ),)
    );
  }
}

