import 'package:animation_app/screens/detail_screen.dart';
import 'package:animation_app/widgets/animated_progress_bar.dart';
import 'package:animation_app/widgets/list_tile_card.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  late AnimationController controller;
  late Animation<double> animation;


  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    controller= AnimationController(
      vsync: this,
      duration: Duration(seconds: 10)
      );
      animation=Tween<double>(begin: 0.0,end: 1.0).animate(controller);
      controller.forward();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Animation App"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            FadeTransition(opacity: animation,
            child: Hero(tag: "car", child: Image.asset("assets/redbmw2.jpeg")),
            ),
            SizedBox(height: 10,),
            ListTileCard(title: "BMW GT5", value: "48.2",color: Colors.orange,),
            SizedBox(height: 10,),
            ListTileCard(title: "mercedes ", value: "10.2",color: Colors.green,),
            SizedBox(height: 10,),
            ListTileCard(title: "forturner", value: "20.2"),
        
            SizedBox(height: 10,),
            AnimatedProgressBar(progressvalue: 0.4),
            SizedBox(height: 10,),
            AnimatedProgressBar(progressvalue: 0.7),
            SizedBox(height: 10,),
            ElevatedButton(onPressed: (){
              Navigator.push(context, PageRouteBuilder(
                transitionDuration: Duration(seconds: 2),
                pageBuilder: (_,_,_)=>DetailScreen()));

            }, child: Text("click me "))

        
          ],
        ),
      ),
    );
  }
}