import 'package:material_ui/material_ui.dart';

class Page2 extends StatelessWidget {
  const Page2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pag2')),
      body: const Center(
        child: Text('This is page2',style: TextStyle(fontSize: 24)),
      ),
    );
  }
}