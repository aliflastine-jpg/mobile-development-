
void printStallCard({
  required String owner,
  required String stall,
  required String town,
  String phone = 'Not available',
}) {
  print('================================');
  print('       FISH STALL CARD');
  print('================================');
  print('Owner: $owner');
  print('Stall: $stall');
  print('Town: $town');
  print('Phone: $phone');
  print('================================');
}

int calculateTotal(int kg, int pricePerKg) {
  return kg * pricePerKg;
}

int applyDiscount(int total, int kg) {
  if (kg >= 10) {
    return total - (total ~/ 10);
  } else {
    return total;
  }
}

String marketAdvice(int total) {
  if (total >= 3000) {
    return 'Great day!';
  } else if (total >= 1500) {
    return 'Fair day.';
  } else {
    return 'Slow day. Try the evening crowd.';
  }
}

void main() {
  // Variables and constants
  String owner = 'Ekai';
  String stall = 'Tilapia Fish Stall';
  String town = 'Kalokol';

  const int pricePerKg = 250;
  const int solarPanelCost = 12000;
  const int weeklySavings = 1500;

  // 1. Print stall card
  printStallCard(
    owner: owner,
    stall: stall,
    town: town,
  );

  // 2. Calculate price for 7 kilograms
  int sevenKgTotal = calculateTotal(7, pricePerKg);
  int sevenKgPrice = applyDiscount(sevenKgTotal, 7);

  print('\nPRICE FOR 7 KG');
  print('Total price: KES $sevenKgPrice');

  // 3. Calculate price for 10 kilograms
  int tenKgTotal = calculateTotal(10, pricePerKg);
  int tenKgPrice = applyDiscount(tenKgTotal, 10);

  print('\nPRICE FOR 10 KG');
  print('Total before discount: KES $tenKgTotal');
  print('Total after discount: KES $tenKgPrice');

  // 4. Price list using a for loop
  print('\nPRICE LIST');
  print('-------------------------------');

  for (int kg = 1; kg <= 12; kg++) {
    int total = calculateTotal(kg, pricePerKg);
    int finalPrice = applyDiscount(total, kg);

    print('$kg kg = KES $finalPrice');
  }

  // 5. Today's sales
  int todayKg = 14;
  int todayTotal = calculateTotal(todayKg, pricePerKg);
  int todaySales = applyDiscount(todayTotal, todayKg);

  print('\nTODAY\'S SALES');
  print('Kilograms sold: $todayKg kg');
  print('Sales after discount: KES $todaySales');
  print('Market advice: ${marketAdvice(todaySales)}');

  // 6. Solar panel savings using a while loop
  int savings = 0;
  int weeks = 0;

  while (savings < solarPanelCost) {
    savings += weeklySavings;
    weeks++;
  }

  print('\nSOLAR PANEL SAVINGS');
  print('Solar panel cost: KES $solarPanelCost');
  print('Weekly savings: KES $weeklySavings');
  print('Weeks needed: $weeks weeks');
  print('Total savings: KES $savings');
}
