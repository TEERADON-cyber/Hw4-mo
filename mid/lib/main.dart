import 'package:material_ui/material_ui.dart';

import 'page1.dart';
import 'page2.dart';
import 'show_pic.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: const MyHomePage(title: 'Hamburger Menu Example'),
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
  Widget _currentPage = const Page1();

  void _onPageSelected(Widget page) {
    setState(() {
      _currentPage = page;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
      ),
      body: _currentPage,
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: <Widget>[
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Text(
                'MENU',
                style: TextStyle(fontSize: 20, color: Colors.white),
              ),
            ),
            menuItem(context, 'Page 1', const Page1()),
            menuItem(context, 'Page 2', const Page2()),
            menuItem(context, 'Show Picture', const ShowPic()),
          ],
        ),
      ),
    );
  }

  ListTile menuItem(BuildContext context, String name, Widget page) {
    return ListTile(
      title: Text(name),
      onTap: () {
        _onPageSelected(page);
        Navigator.pop(context);
      },
    );
  }
}
