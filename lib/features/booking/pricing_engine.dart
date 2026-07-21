class PricingEngine {
  static const double baseFare = 100.0; // Rs. 100
  static const double perKmRate = 30.0; // Rs. 30/km

  static double calculateFare({
    required double distanceInKm,
    required String packageType,
    String? promoCode,
  }) {
    double weightSurcharge = 0.0;

    // Weight brackets based on Careem/inDrive box styles
    switch (packageType.toLowerCase()) {
      case 'documents':
        weightSurcharge = 0.0;
        break;
      case 'food':
        weightSurcharge = 50.0;
        break;
      case 'groceries':
        weightSurcharge = 100.0;
        break;
      case 'electronics':
        weightSurcharge = 150.0;
        break;
      case 'heavy box':
      case 'custom':
        weightSurcharge = 250.0;
        break;
      default:
        weightSurcharge = 50.0;
    }

    double total = baseFare + (distanceInKm * perKmRate) + weightSurcharge;

    // Dummy promo logic
    if (promoCode != null && promoCode.toUpperCase() == 'SPEEDY50') {
      total -= 50.0;
    }

    // Minimum fare boundary
    return total < baseFare ? baseFare : total;
  }
}
