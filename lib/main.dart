import 'dart:developer';

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        floatingActionButtonTheme: FloatingActionButtonThemeData(
          backgroundColor: Colors.amber,
        ),

        colorScheme: ColorScheme.fromSeed(seedColor: Colors.white),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  // This widget is the home page of your application. It is stateful, meaning
  // that it has a State object (defined below) that contains fields that affect
  // how it looks.

  // This class is the configuration for the state. It holds the values (in this
  // case the title) provided by the parent (in this case the App widget) and
  // used by the build method of the State. Fields in a Widget subclass are
  // always marked "final".

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;
  final TextEditingController _controller = TextEditingController(
    text: '123459870',
  );
  final _formKey = GlobalKey<FormState>();
  @override
  void initState() {
    log('init state called');
    super.initState();
  }

  @override
  void didChangeDependencies() {
    log('did change dependencies called');
    super.didChangeDependencies();
  }

  @override
  void dispose() {
    log('dispose called');
    super.dispose();
  }

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  void _decrementCounter() {
    setState(() {
      _counter--;
    });
  }

  @override
  Widget build(BuildContext context) {
    log('build called');
    return Material(
      child: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.only(
            top: MediaQuery.of(context).viewPadding.top,
            left: 16,
            right: 16,
          ),
          child: Column(
            spacing: 16,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: <Widget>[
              Container(
                width: 200,
                height: 100,
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.red, width: 2),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(15),
                    bottomRight: Radius.circular(15),
                  ),
                ),
                child: Center(
                  child: Text(
                    'Hi my counter now is $_counter',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.red,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
              Container(
                width: 300,
                height: 300,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xffF5AFAF), Color(0xffFBEFEF)],
                    begin: AlignmentGeometry.xy(3, 0),
                    end: Alignment.bottomLeft,
                  ),
                ),
              ),
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                padding: EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withAlpha(20),
                      spreadRadius: 0,
                      blurRadius: 9,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  spacing: 8,
                  children: [
                    Row(
                      spacing: 16,
                      children: [
                        Container(
                          width: 100,
                          height: 100,
                          decoration: BoxDecoration(
                            color: Colors.red,
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Product Name',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Text(
                              'Resturant Name',
                              style: TextStyle(
                                fontSize: 10,
                                color: Color(0xffA5A5A5),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Row(
                              spacing: 16,
                              children: [
                                Text(
                                  '250\$',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14,
                                  ),
                                ),
                                Row(
                                  children: [
                                    Icon(Icons.star, color: Colors.orange),
                                    Text('4.5 (23)'),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),

                    Column(
                      spacing: 20,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Icon(Icons.favorite, color: Colors.red),
                        Container(
                          width: 30,
                          height: 30,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(50),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.shade300,
                                blurRadius: 5,
                              ),
                            ],
                          ),
                          child: Icon(Icons.add, color: Colors.orange),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Row(
                  children: [
                    Expanded(child: Container(height: 100, color: Colors.red)),
                    Expanded(
                      child: Container(height: 100, color: Colors.yellow),
                    ),
                    Expanded(
                      child: Container(height: 100, color: Colors.black),
                    ),
                    Expanded(child: Container(height: 100, color: Colors.blue)),
                    Expanded(child: Container(height: 100, color: Colors.grey)),
                    Expanded(
                      child: Container(height: 100, color: Colors.green),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Row(
                  children: [
                    Expanded(child: Container(height: 100, color: Colors.red)),
                    Expanded(
                      child: Container(height: 100, color: Colors.yellow),
                    ),
                    Expanded(
                      child: Container(height: 100, color: Colors.black),
                    ),
                    Expanded(child: Container(height: 100, color: Colors.blue)),
                    Expanded(child: Container(height: 100, color: Colors.grey)),
                    Expanded(
                      child: Container(height: 100, color: Colors.green),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Row(
                  children: [
                    Expanded(child: Container(height: 100, color: Colors.red)),
                    Expanded(
                      child: Container(height: 100, color: Colors.yellow),
                    ),
                    Expanded(
                      child: Container(height: 100, color: Colors.black),
                    ),
                    Expanded(child: Container(height: 100, color: Colors.blue)),
                    Expanded(child: Container(height: 100, color: Colors.grey)),
                    Expanded(
                      child: Container(height: 100, color: Colors.green),
                    ),
                  ],
                ),
              ),
              Container(width: 100, height: 100, color: Colors.red),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Image.asset('assets/banner.png', fit: BoxFit.cover),
              ),
              IconButton(
                style: ButtonStyle(
                  backgroundColor: WidgetStatePropertyAll(Colors.black12),
                  foregroundColor: WidgetStatePropertyAll(Colors.white),
                  //  elevation: WidgetStatePropertyAll(5),
                  padding: WidgetStatePropertyAll(
                    EdgeInsets.symmetric(vertical: 18),
                  ),
                  shape: WidgetStatePropertyAll(
                    RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  textStyle: WidgetStatePropertyAll(
                    TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                  ),
                ),
                onPressed: () {
                  _decrementCounter();
                },
                icon: Icon(Icons.remove),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ButtonStyle(
                      backgroundColor: WidgetStatePropertyAll(Colors.black12),
                      foregroundColor: WidgetStatePropertyAll(Colors.white),
                      //  elevation: WidgetStatePropertyAll(5),
                      padding: WidgetStatePropertyAll(
                        EdgeInsets.symmetric(vertical: 18),
                      ),
                      shape: WidgetStatePropertyAll(
                        RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      textStyle: WidgetStatePropertyAll(
                        TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                      ),
                    ),
                    onPressed: () {
                      _formKey.currentState!.validate();
                    },
                    child: Text(MediaQuery.of(context).orientation.toString()),
                  ),
                ),
              ),

              Form(
                key: _formKey,
                child: Column(
                  spacing: 16,
                  children: [
                    TextFormField(
                      controller: _controller,
                      keyboardType: TextInputType.emailAddress,

                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your name';
                        }
                        if (value.length < 8) {
                          return 'Please enter at least 8 characters';
                        }
                        return null;
                      },

                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        labelText: 'Name',

                        counterText: 'No of characters: 8',

                        enabled: true,
                      ),
                    ),
                    TextFormField(
                      controller: _controller,
                      onChanged: (value) {
                        log(_controller.text);
                      },

                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        labelText: 'Email',
                        hintText: 'example@mail.com',
                        //   counter: Text('$_counter'),
                        icon: Image.asset(
                          'assets/banner.png',
                          fit: BoxFit.cover,
                          height: 25,
                          width: 25,
                        ),
                        prefixIcon: Icon(Icons.email, color: Colors.grey),
                        suffixIcon: Icon(Icons.email, color: Colors.black87),

                        counterText: 'No of characters: $_counter',
                        //   disabledBorder: UnderlineInputBorder(),
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 200),
            ],
          ),
        ),
      ),
    );
  }
}
