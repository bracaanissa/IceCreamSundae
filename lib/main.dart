import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  var _peanuts = false;
  var _almonds = false;
  var _strawberries = false;
  var _gummybears = false;
  var _mnms = false;
  var _brownies = false;
  var _oreos = false;
  var _marshmallows = false;
  var _fudgeValue = 2;
  var _selectedSize = 'Small';
  var _selectedFlavor = 'Vanilla';
  var _theworks = 'The Works';

  @override
  Widget build(BuildContext context) {
    var textTheme;
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
            title: const Text('Ice Cream Sundae'),
            backgroundColor: Colors.pinkAccent,
            actions: [
              PopupMenuButton<String>(
                onSelected: (String result) {},
                itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
                  const PopupMenuItem<String>(
                    value: 'Order History',
                    child: Text('Order History'),
                  ),
                  const PopupMenuItem<String>(
                    value: 'About',
                    child: Text('About'),
                  )
                ],
              )
            ]),
        body: SafeArea(
          child: SingleChildScrollView(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const SizedBox(height: 20),
                  Text(
                    'Sundae Maker',
                    style: Theme.of(context)
                        .textTheme
                        .headline5
                        ?.copyWith(color: Colors.blue),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    "\$2.99",
                    style: Theme.of(context)
                        .textTheme
                        .headline5
                        ?.copyWith(color: Colors.red),
                  ),
                  DropdownButton<String>(
                    value: _selectedFlavor,
                    onChanged: (String? newValue) {
                      setState(() {
                        _selectedFlavor = newValue!;
                      });
                    },
                    items: <String>['Vanilla', 'Chocolate', 'Strawberry']
                        .map<DropdownMenuItem<String>>((String value) {
                      return DropdownMenuItem<String>(
                        value: value,
                        child: Text(value),
                      );
                    }).toList(),
                  ),
                  DropdownButton<String>(
                    value: _selectedSize,
                    onChanged: (String? newValue) {
                      setState(() {
                        _selectedSize = newValue!;
                      });
                    },
                    items: <String>['Small', 'Medium', 'Large']
                        .map<DropdownMenuItem<String>>((String value) {
                      return DropdownMenuItem<String>(
                        value: value,
                        child: Text(value),
                      );
                    }).toList(),
                  ),
                  CheckboxListTile(
                    value: _peanuts,
                    title: const Text('Peanuts'),
                    onChanged: (bool? newValue) {
                      setState(() {
                        _peanuts = newValue!;
                      });
                    },
                  ),
                  CheckboxListTile(
                    value: _almonds,
                    title: const Text('Almonds'),
                    onChanged: (bool? newValue) {
                      setState(() {
                        _almonds = newValue!;
                      });
                    },
                  ),
                  CheckboxListTile(
                    value: _strawberries,
                    title: const Text('Strawberries'),
                    onChanged: (bool? newValue) {
                      setState(() {
                        _strawberries = newValue!;
                      });
                    },
                  ),
                  CheckboxListTile(
                    value: _gummybears,
                    title: const Text('Gummy Bears'),
                    onChanged: (bool? newValue) {
                      setState(() {
                        _gummybears = newValue!;
                      });
                    },
                  ),
                  CheckboxListTile(
                    value: _mnms,
                    title: const Text('M&Ms'),
                    onChanged: (bool? newValue) {
                      setState(() {
                        _mnms = newValue!;
                      });
                    },
                  ),
                  CheckboxListTile(
                    value: _brownies,
                    title: const Text('Brownies'),
                    onChanged: (bool? newValue) {
                      setState(() {
                        _brownies = newValue!;
                      });
                    },
                  ),
                  CheckboxListTile(
                    value: _oreos,
                    title: const Text('Oreos'),
                    onChanged: (bool? newValue) {
                      setState(() {
                        _oreos = newValue!;
                      });
                    },
                  ),
                  CheckboxListTile(
                    value: _marshmallows,
                    title: const Text('Marshmallows'),
                    onChanged: (bool? newValue) {
                      setState(() {
                        _marshmallows = newValue!;
                      });
                    },
                  ),
                  Slider(
                    value: _fudgeValue.toDouble(),
                    min: 0.0,
                    max: 3.0,
                    divisions: 3,
                    label: _fudgeValue.toString(),
                    onChanged: (double newValue) {
                      setState(() {
                        _fudgeValue = newValue.toInt();
                      });
                    },
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.orange,
                        ),
                        child: const Text('The Works'),
                      ),
                      ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.orange,
                        ),
                        child: const Text('Reset'),
                      ),
                      ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.orange,
                          ),
                          child: const Text('Order'))
                    ],
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
