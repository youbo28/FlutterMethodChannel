import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  late String userName = "";
  TextEditingController textInputControl = TextEditingController();
  var channel = const MethodChannel("my_channel");

  Future<void> callNativeCode(String name) async {
    try {
      userName = await channel.invokeMethod("userName", {"name": name});
      setState(() {});
    } catch (e) {
      print("Error calling native code: $e");
    }
  }

  @override
  void dispose() {
    textInputControl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('This is my first native code app'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: EdgeInsetsGeometry.symmetric(
                horizontal: 20,
                vertical: 10,
              ),
              child: TextField(
                controller: textInputControl,
                decoration: const InputDecoration(
                  hintText: "Enter your name",
                  labelText: "Name",
                ),
              ),
            ),

            MaterialButton(
              color: Colors.green,
              textColor: Colors.white,
              padding: EdgeInsetsGeometry.symmetric(
                horizontal: 30,
                vertical: 15,
              ),

              onPressed: () {
                String userName = textInputControl.text;
                if (userName.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Please enter your name")),
                  );
                  return;
                }
                callNativeCode(userName);
              },
              child: Text("Press Me"),
            ),
            const SizedBox(height: 20),
            Text(
              userName,
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
