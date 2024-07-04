import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pushReplacementNamed(context, '/login');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SplashscreenWidget(),
    );
  }
}

class SplashscreenWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // Figma Flutter Generator SplashscreenWidget - FRAME
    return Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment(-2, 0.5),
            end: Alignment(2, 0.5),
            colors: [
              Color.fromRGBO(132, 212, 255, 1),
              Color.fromRGBO(81, 255, 162, 1)
            ],
            stops: [0.0, 1.0],
          ),
        ),
        child: const Center(
          child: Text('SAPAT',
              style: TextStyle(
                color: Colors.white,
                fontSize: 64,
                decoration: TextDecoration.none,
                fontWeight: FontWeight.w900,
                fontFamily: 'Poopins',
              )),
        ));
  }
}
