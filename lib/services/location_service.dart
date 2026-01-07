import 'package:first_aid/models/location.dart';
import 'package:first_aid/data/location_data.dart';

class LocationService {
  static Country? _selectedCountry;

  Location getUserLocation() {
    Country userCountry = _selectedCountry ?? Country.cambodia;
    
    return countryLocations.firstWhere(
      (location) => location.country == userCountry,
    );
  }

  String getCountryName(Country country) {
    String name = country.name;
    return name[0].toUpperCase() + name.substring(1);
  }

  String getEmergencyNumber() {
    Location location = getUserLocation();
    return location.emergencyNumber;
  }

  String getFlagImage() {
    Location location = getUserLocation();
    return location.flagImg;
  }

  void setUserLocation(Country country) {
    _selectedCountry = country;
  }

  Country? getSelectedCountry() {
    return _selectedCountry;
  }

  bool hasSelectedCountry() {
    return _selectedCountry != null;
  }



  List<Location> getAllLocations() {
    return countryLocations;
  }
}
