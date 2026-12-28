import 'package:material_ui/material_ui.dart';

class Page1 extends StatelessWidget {
  const Page1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pag1')),
      body: const Center(
        child: Text('This is page1',style: TextStyle(fontSize: 24)),
      ),
    );
  }
}