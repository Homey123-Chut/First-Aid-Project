import 'package:flutter/material.dart';
import 'location_screen.dart';

class Welcome extends StatefulWidget {
  const Welcome({
    super.key,
  });

  @override
  State<Welcome> createState() => _WelcomeState();
}

class _WelcomeState extends State<Welcome> {
   bool click = false; 

  void getStarted() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => LocationScreen(),
      ),
    );
    setState(() {
      click = !click;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:  const Color.fromARGB(255, 2, 32, 83),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
                Column(
                  children: [
                     SizedBox(height: 30),
                    Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                              Icon(
                                Icons.waving_hand,
                                size: 40,
                                color: Colors.orange,
                              ),
                         SizedBox(width: 30),
                        Text(
                          'Welcome',
                          style: TextStyle(
                            fontSize: 40,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ],
                      ),
                    ),
                    
                    SizedBox(height: 50),
            
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(50),
                      color: const Color.fromARGB(255, 13, 20, 152),
                      child: Text(
                        'First Aid',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 30,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
            
                Container(
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(100),
                  ),
                  child: SizedBox(
                    width: 150,
                    height: 150,
                    child: Image.asset('assets/logo.png'),
                  ),
                ),
            
                Padding(
                  padding: EdgeInsets.all(40),
                  child: ElevatedButton(
                    onPressed: getStarted,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      padding: EdgeInsets.symmetric(
                        horizontal: 50,
                        vertical: 25,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    child: Text('Get Started',
                      style: TextStyle(
                        fontSize: 20,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
      ),
    );
  }
}
