import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:untitled/main.dart';

class DetailsPage extends StatefulWidget {
  const DetailsPage({super.key});

  @override
  State<DetailsPage> createState() => _DetailsPageState();
}

class _DetailsPageState extends State<DetailsPage> {
  List<String> tem = ['Item 1', 'Item 2', 'Item 3'];
  final items = List<String>.generate(100, (index) => 'Item ${index + 1}');
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Details Page'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
        body: ListView.builder(
          itemBuilder: (context, index) {
            return ListTile(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const MyHomePage(title: 'J SHOP'),
                  ),
                );
              },
              leading: FlutterLogo(),
              title: Text(tem[index], style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.blue), ),
              subtitle: const Text('Description for Item 1'),
              trailing: const Icon(Icons.arrow_forward, color: Colors.blue, size: 24,),
            );
          },
          itemCount: tem.length,
        ),
    );

  }
}