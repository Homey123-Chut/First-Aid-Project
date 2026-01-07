import 'package:flutter/material.dart';
import 'package:first_aid/models/location.dart';
import 'package:first_aid/data/location_data.dart';
import 'package:first_aid/services/location_service.dart';
import 'home_screen.dart';

class LocationScreen extends StatefulWidget {
  final LocationService locationService;

  LocationScreen({
    super.key,
    LocationService? locationService,
  }) : locationService = locationService ?? LocationService();

  @override
  State<LocationScreen> createState() => _LocationScreenState();
}

class _LocationScreenState extends State<LocationScreen> {
  
  void goBack() {
    Navigator.pop(context);
  }

  void goHomeScreen(Location location) {
    widget.locationService.setUserLocation(location.country);
    
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => HomeScreen(location: location),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF566ECD),
      appBar: AppBar(
        backgroundColor: Color(0xFF566ECD),
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            size: 30,
            color: Colors.white,
          ),
          onPressed: goBack,
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
           Text('Location',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 40,
              ),
            ),
           SizedBox(height: 40),
           Text('Select Location',
              style: TextStyle(
                color: Colors.white,
                fontSize: 30,
              ),
            ),
           SizedBox(height: 30),
            Expanded(
              child: ListView.builder(
                itemCount: countryLocations.length,
                itemBuilder: (context, index) {
                  final location = countryLocations[index];
                  return Container(
                    height: 80,
                    margin: EdgeInsets.only(bottom: 10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Center(
                      child: ListTile(
                        contentPadding: EdgeInsets.symmetric(horizontal: 40),
                        leading: Image.asset(
                          location.flagImg,
                          width: 70,
                          height: 50,
                          fit: BoxFit.contain,
                        ),
                        title: Text(
                          location.country.name,
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                        onTap: () => goHomeScreen(location),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

