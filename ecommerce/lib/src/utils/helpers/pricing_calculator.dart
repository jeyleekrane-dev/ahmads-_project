class JAppCalculator {
  static double calculateTotalPrice (double productPrice, String location){
    double taxRate = getTaxRateForLocation(location);
    double taxAmount = productPrice*taxRate;

    double shipmentCost =getShipmentCost(location);
    double totalPrice = productPrice * taxAmount * shipmentCost ;
    return totalPrice ;
  }
  static  String calculateShipmentCost (double productPrice, String location){
    double shipmentCost = getShipmentCost(location);
    return shipmentCost.toStringAsFixed(2);
  }
  static  String calculateTax (double productPrice, String location){
    double taxRate = getTaxRateForLocation(location);
    double taxAmount = productPrice * taxRate;


    return taxAmount.toStringAsFixed(2);
  }
  static double getShipmentCost(String location){
    return 5.00;
  }
  static double getTaxRateForLocation(String location){
    return 5.00;
  }
}