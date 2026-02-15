import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatefulWidget {
  const MyApp({super.key});
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> with SingleTickerProviderStateMixin {
  int _counter = 0;
  bool _isDark = false;
  bool _isFirstImage = true;

  late AnimationController _controller;
  late Animation<double> _incoming;
  late Animation<double> _outgoing;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    )..value = 1.0;
    _incoming = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
    _outgoing = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _increment(int amount) => setState(() => _counter += amount);
  void _decrement() => setState(() => _counter = _counter > 0 ? _counter - 1 : 0);
  void _reset() => setState(() => _counter = 0);
  void _toggleTheme() => setState(() => _isDark = !_isDark);
  void _toggleImage() {
    setState(() => _isFirstImage = !_isFirstImage);
    _controller.reset();
    _controller.forward();
  }

  Color get _counterColor =>
      _counter == 0 ? Colors.grey : _counter < 20 ? Colors.green : _counter < 50 ? Colors.orange : Colors.red;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CW1 Counter & Toggle',
      themeMode: _isDark ? ThemeMode.dark : ThemeMode.light,
      theme: ThemeData.light(useMaterial3: true),
      darkTheme: ThemeData.dark(useMaterial3: true),
      home: Scaffold(
        appBar: AppBar(
          title: const Text('CW1 - Counter & Image Toggle'),
          actions: [
            IconButton(
              icon: Icon(_isDark ? Icons.light_mode : Icons.dark_mode),
              onPressed: _toggleTheme,
            )
          ],
        ),
        body: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Counter: $_counter',
                  style: Theme.of(context).textTheme.headlineMedium!.copyWith(color: _counterColor),
                ),
                const SizedBox(height: 30),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton(onPressed: () => _increment(1), child: const Text('+1')),
                    const SizedBox(width: 10),
                    ElevatedButton(onPressed: () => _increment(5), child: const Text('+5')),
                    const SizedBox(width: 10),
                    ElevatedButton(onPressed: () => _increment(10), child: const Text('+10')),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton(onPressed: _counter > 0 ? _decrement : null, child: const Text('-1')),
                    const SizedBox(width: 10),
                    ElevatedButton(onPressed: _reset, child: const Text('Reset')),
                  ],
                ),
                const SizedBox(height: 50),
                SizedBox(
                  width: 300,
                  height: 300,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      FadeTransition(
                        opacity: _outgoing,
                        child: Image.asset(
                          _isFirstImage ? 'assets/image2.png' : 'assets/image1.png',
                          fit: BoxFit.contain,
                        ),
                      ),
                      FadeTransition(
                        opacity: _incoming,
                        child: Image.asset(
                          _isFirstImage ? 'assets/image1.png' : 'assets/image2.png',
                          fit: BoxFit.contain,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                ElevatedButton(onPressed: _toggleImage, child: const Text('Toggle Image')),
              ],
            ),
          ),
        ),
      ),
    );
  }
}