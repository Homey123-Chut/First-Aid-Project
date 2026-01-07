
enum Country {
  cambodia,
  french,
  usa,
  switherland,
  china,
  laos,
  vietnam,
  myanmar
}

class Location {
  Country country;
  String emergencyNumber;
  String flagImg;

  Location({
      required this.country,
      required this.emergencyNumber,
      required this.flagImg,
    });
}
 