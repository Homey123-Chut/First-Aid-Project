import 'package:flutter/material.dart';
import 'package:first_aid/ui/screens/home_screen.dart';
import 'package:first_aid/ui/screens/emergency_screen.dart';
import 'package:first_aid/services/location_service.dart';

class NavButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;
  final Color iconColor;
  final Color backgroundColor;
  final double iconSize;
  final double padding;
  final double borderRadius;

  const NavButton({
    super.key,
    required this.icon,
    required this.onPressed,
    required this.iconColor,
    required this.backgroundColor,
    this.iconSize = 25,
    this.padding = 8,
    this.borderRadius = 10,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40,
      height: 40,
      padding: EdgeInsets.all(padding),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.all(Radius.circular(200)),
      ),
      child: IconButton(
        icon: Icon(
          icon,
          size: iconSize,
          color: iconColor,
        ),
        onPressed: onPressed,
        padding: EdgeInsets.zero,
      ),
    );
  }
}

class CustomBottomNavBar extends StatefulWidget {
  final LocationService locationService;

  CustomBottomNavBar({
    super.key,
    LocationService? locationService,
  }) : locationService = locationService ?? LocationService();

  @override
  State<CustomBottomNavBar> createState() => _CustomBottomNavBarState();
}

class _CustomBottomNavBarState extends State<CustomBottomNavBar> {

  void goToHome() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => HomeScreen(
          location: widget.locationService.getUserLocation(),
        ),
      ),
    );
  }

  void goToSearch() {
    
  }

  void goToPhone() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => EmergencyScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70,
      decoration: BoxDecoration(
        color: Colors.white,

      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          NavButton(
            icon: Icons.home,
            onPressed: goToHome,
            iconColor: Colors.white,
            backgroundColor: Colors.red,
          ),
          NavButton(
            icon: Icons.search,
            onPressed: goToSearch,
            iconColor: Colors.white,
            backgroundColor: Colors.grey,
          ),
          NavButton(
            icon: Icons.phone,
            onPressed: goToPhone,
            iconColor: Colors.white,
            backgroundColor: Colors.green,
          ),
        ],
      ),
    );
  }
}
