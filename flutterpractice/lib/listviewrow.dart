import 'package:flutter/material.dart';

class ListViewRow extends StatelessWidget {
  final List<Map<String, String>> items = [
    {'title': 'Card 1', 'subtitle': 'This is the first card'},
    {'title': 'Card 2', 'subtitle': 'This is the second card'},
    {'title': 'Card 3', 'subtitle': 'This is the third card'},
    {'title': 'Card 4', 'subtitle': 'This is the fourth card'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("list view builder row ",
        style: TextStyle(
          fontSize: 20
        ),),
        centerTitle: true,
      ),
      body: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: items.length,
        itemBuilder: (context,index){
          return Card(
            margin: EdgeInsets.all(16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(5)
            ),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(items[index]['title']!,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold
                ),),
                SizedBox(height:10),
                 Text(items[index]['subtitle']!,
                style: TextStyle(
                  fontSize: 16,
                ),),
              
              
                ],
              ),
            ),
          );
        }),
    );
  }
}