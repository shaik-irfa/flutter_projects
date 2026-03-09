import 'package:flutter/material.dart';
import 'quote.dart';
import 'quote_card.dart';

void main() {
  runApp(MaterialApp(home: Quotelist()));
}

class Quotelist extends StatefulWidget {
  const Quotelist({super.key});

  @override
  State<Quotelist> createState() => _QuotelistState();
}

class _QuotelistState extends State<Quotelist> {
  List<Quote> quotes = [
    Quote(text: "Flutter makes app development fast and fun.", author: "Shaik Irfan"),
    Quote(text: "Stateful widgets help manage dynamic user data.", author: "Flutter Dev"),
    Quote(text: "SetState function rebuilds the widget efficiently.", author: "Flutter Docs"),
  ];

  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        title: Text("Quotes List"),
        centerTitle: true,
        backgroundColor: Colors.redAccent,
      ),
      body: ListView(
        children: quotes.map((quote) =>  Quotecard(quote: quote)).toList(),
      ),
    );
  }
}

