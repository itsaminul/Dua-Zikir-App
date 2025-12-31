import 'package:flutter/material.dart';

class ZikrScreen extends StatefulWidget {
  @override
  _ZikrScreenState createState() => _ZikrScreenState();
}

class _ZikrScreenState extends State<ZikrScreen> {
  int count = 0;
  int target = 33;

  void increment() {
    if (count < target) {
      setState(() {
        count++;
      });
    }
  }

  void reset() {
    setState(() {
      count = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    final textColor = Theme.of(context).textTheme.bodyLarge!.color;
    final background = Theme.of(context).scaffoldBackgroundColor;

    return Scaffold(
      appBar: AppBar(title: Text('Zikr Counter')),
      body: Container(
        color: background,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('$count',
                style: TextStyle(fontSize: 60, fontWeight: FontWeight.bold, color: textColor)),
            SizedBox(height: 10),
            Text('Target: $target', style: TextStyle(color: textColor)),
            SizedBox(height: 30),
            ElevatedButton(
              onPressed: increment,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
                elevation: 5,
                padding: const EdgeInsets.symmetric(
                  horizontal: 50,
                  vertical: 16,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              child: const Text(
                'COUNT',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.2,
                ),
              ),
            ),

            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextButton(onPressed: reset, child: Text('RESET',style: TextStyle(color: Colors.red),)),
                SizedBox(width: 20),
                DropdownButton<int>(
                  value: target,
                  items: [33, 99, 100]
                      .map(
                        (e) => DropdownMenuItem(
                      value: e,
                      child: Text('$e'),
                    ),
                  )
                      .toList(),
                  onChanged: (value) {
                    setState(() {
                      target = value!;
                      count = 0;
                    });
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
