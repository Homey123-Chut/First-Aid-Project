import 'package:flutter/material.dart';
import 'package:first_aid/services/location_service.dart';
import 'package:first_aid/ui/screens/welcome.dart';

class EmergencyScreen extends StatefulWidget {
  final LocationService locationService;

  EmergencyScreen({
    super.key,
    LocationService? locationService,
  }) : locationService = locationService ?? LocationService();

  @override
  State<EmergencyScreen> createState() => _EmergencyScreenState();
}

class _EmergencyScreenState extends State<EmergencyScreen> {
  late String emergencyNumber;
  late String countryName;

  @override
  void initState() {
    super.initState();
    emergencyNumber = widget.locationService.getEmergencyNumber();
    countryName = widget.locationService.getCountryName(
      widget.locationService.getUserLocation().country,
    );
  }

  void goToWelcome() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const Welcome(),
      ),
    );

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFD32F2F),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 40),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 24),
              child: Text(
                'Emergency Contact',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                  height: 1.2,
                ),
              ),
            ),

            const SizedBox(height: 40),

            Container(
              width: 120,
              height: 120,
              decoration: const BoxDecoration(
                color: Color(0xFF4CAF50),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.phone,
                size: 60,
                color: Colors.white,
              ),
            ),

            const SizedBox(height: 40),

            Text(
              emergencyNumber,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 72,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            Text(
              countryName,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 48,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 60),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1976D2),
                  minimumSize: const Size(200, 60),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                onPressed: goToWelcome,
                child: const Text(
                  'Done',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 40),
            
          ],
        ),
      ),
    );
  }
}
