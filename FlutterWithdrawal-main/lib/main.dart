import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: WithdrawalScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class WithdrawalScreen extends StatefulWidget {
  @override
  _WithdrawalScreenState createState() => _WithdrawalScreenState();
}

class _WithdrawalScreenState extends State<WithdrawalScreen> {
  int balance = 2000;

  void withdraw(int amount) {
    if (balance >= amount) {
      setState(() {
        balance -= amount;
      });
    }else {

    }
}



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF0F0620),
      body: Center(
        child: Container(
          margin: EdgeInsets.all(20),
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Color(0xFF1C0F3F),
            borderRadius: BorderRadius.circular(20),
          ),
          width: 320,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: Color(0xFFD9D6FE),
                    child: Text("S", style: TextStyle(color: Color(0xFF7C3AED))),
                  ),
                  SizedBox(width: 10),
                  Text(
                    "Sarah Williams",
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                ],
              ),
              SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Your Balance",
                    style: TextStyle(color: Colors.grey, fontSize: 16),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        "$balance",
                        style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
                      ),
                      Text(
                        "In Rupees",
                        style: TextStyle(color: Colors.grey, fontSize: 12),
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 30),

              Text(
                "Withdraw",
                style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10),
              Text(
                "CHOOSE SUM (IN RUPEES)",
                style: TextStyle(color: Colors.grey),
              ),
              SizedBox(height: 20),

              Wrap(
                spacing: 20,
                runSpacing: 15,
                children: [
                  moneyButton(50),
                  moneyButton(100),
                  moneyButton(200),
                  moneyButton(500),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget moneyButton(int amount) {
    return Container(
      width: 100,
      child: OutlinedButton(
        onPressed: () => withdraw(amount),
        child: Text("$amount"),
        style: OutlinedButton.styleFrom(
          foregroundColor: Colors.white,
          side: BorderSide(color: Colors.white),
          padding: EdgeInsets.symmetric(vertical: 12),
        ),
      ),
    );
  }
}

