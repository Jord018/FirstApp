import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:untitled/details.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'J SHOP',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color.fromARGB(255, 255, 255, 255)),
        fontFamily: 'maa',
      ),
      home: DetailsPage(),
      debugShowCheckedModeBanner:  false,
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final TextEditingController priceController = TextEditingController();
  final TextEditingController amountController = TextEditingController();
  final TextEditingController getMoneyController = TextEditingController();

  double total = 0;
  double change = 0;

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(
          widget.title,
          style: const TextStyle(
            fontWeight: FontWeight.w700,
            fontStyle: FontStyle.italic,
            fontSize: 28,
            color: Colors.blue
            
          ),
        ),
      ),
      body: Column(

          children: [
            Text(
              "J SHOP",
              style: TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.w700,
                color: Colors.blue,
              ),
            ),
            Image.asset(
              'assets/images.jpg',
              width: 300,
              height: 300,
            ),
            SizedBox(height: 8,),
            priceTextField(),
            SizedBox(height: 8,),
            amountTextField(),
            SizedBox(height: 8,),
            TotalButton(),
            showTotalText(),
            GetMoneyTextField(),
            SizedBox(height: 8,),
            ChangeButton(),
            showChangeText(),

          ],

        ),
      );

  }

  Widget priceTextField(){
    return TextField(
      controller: priceController,
      style: TextStyle(
        fontFamily: 'maa',
      ),
      decoration: InputDecoration(
        border: OutlineInputBorder(),
        labelText: "price per item",
        labelStyle: TextStyle(
          fontFamily: 'maa',
        ),
      ),
      keyboardType: TextInputType.number,
      inputFormatters: <TextInputFormatter>[FilteringTextInputFormatter.digitsOnly],
    );
  }

  Widget amountTextField(){
    return TextField(
      controller: amountController,
      decoration: InputDecoration(
        border: OutlineInputBorder(),
        labelText: "amount of items"
      ),
      keyboardType: TextInputType.number,
      inputFormatters: <TextInputFormatter>[FilteringTextInputFormatter.digitsOnly],
    );
  }

  Widget GetMoneyTextField(){
    return TextField(
      controller: getMoneyController,
      decoration: InputDecoration(
        border: OutlineInputBorder(),
        labelText: "get money"
      ),
      keyboardType: TextInputType.number,
      inputFormatters: <TextInputFormatter>[FilteringTextInputFormatter.digitsOnly],
    );
  }

  Widget TotalButton() {
    return ElevatedButton(
      onPressed: () {
        if (priceController.text.isNotEmpty && amountController.text.isNotEmpty) {
          setState(() {
            total = double.parse(priceController.text) * double.parse(amountController.text);
          });
        }
      },
      child: const Text('Calculate Total'),
    );
  }

  Widget ChangeButton() {
    return ElevatedButton(
      onPressed: () {
        if (getMoneyController.text.isNotEmpty) {
          double money = double.parse(getMoneyController.text);
          if (money < total) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("money is not enough")),
            );
          } else {
            setState(() {
              change = money - total;
            });
          }
        }
      },
      child: const Text('Calculate Change'),
    );
  }

  Widget showTotalText() {
    return Text("total : $total Bath");
  }
  Widget showChangeText() {
    return Text("change : $change Bath");
  }
}
