import 'package:material_ui/material_ui.dart';

class ShowPic extends StatefulWidget {
  const ShowPic({super.key});

  @override
  State<ShowPic> createState() => _ShowPicState();
}

class _ShowPicState extends State<ShowPic> {
  String _selectedImage = 'assets/images/cap.jpg'; // default image

  void _changeImage(String imagePath) {
    setState(() {
      _selectedImage = imagePath;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Show Picture')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(_selectedImage, width: 300, fit: BoxFit.cover),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [btShowPic1(), const SizedBox(width: 10), btShowPic2()],
            ),
          ],
        ),
      ),
    );
  }

  ElevatedButton btShowPic1() {
    return ElevatedButton(
      onPressed: () => _changeImage('assets/images/cap.jpg'),
      child: const Text('Captain America'),
    );
  }

  ElevatedButton btShowPic2() {
    return ElevatedButton(
      onPressed: () => _changeImage('assets/images/doom.jpg'),
      child: const Text('Dr.Doom'),
    );
  }
}
