import 'dart:io';

String? readLine(String label) {
  stdout.write(label);
  final input = stdin.readLineSync();
  return input?.trim();
}

int? readWholeNumber(String label) {
  final text = readLine(label);
  return text == null ? null : int.tryParse(text);
}

double? readDecimal(String label) {
  final text = readLine(label);
  return text == null ? null : double.tryParse(text);
}

String pesos(num value) => 'PHP ${value.toStringAsFixed(2)}';

double round2(double v) => (v * 100).round() / 100;

String readRequiredName(String label) {
  while (true) {
    final name = readLine(label);
    if (name == null) return '';
    if (name.isNotEmpty) return name;
    print('Name cannot be empty.');
  }
}

bool readYesNo(String label) {
  while (true) {
    final raw = readLine(label);
    if (raw == null) return false;
    final choice = raw.toUpperCase();
    if (choice == 'Y') return true;
    if (choice == 'N') return false;
    print('Enter Y or N.');
  }
}

void showMenu() {
  print('\n--- PRODUCT MENU ---');
  print('101 - Keyboard (${pesos(850.00)})');
  print('102 - Mouse (${pesos(450.00)})');
  print('103 - USB Flash Drive (${pesos(650.00)})');
  print('104 - Headset (${pesos(1200.00)})');
  print('105 - Webcam (${pesos(1500.00)})');
  print('0 - Finish order');
}

void main() {
  print('ABC RETAIL STORE');

  int totalTransactions = 0;
  int totalItemsSold = 0;
  double grossSales = 0;
  double totalDiscounts = 0;
  double totalSalesTax = 0;
  double totalSales = 0;
  double highestSale = 0;
  int receiptNum = 1;

  while (true) {
    final customer = readRequiredName('Customer name: ');
    if (customer.isEmpty) break;

    final isMember = readYesNo('Member? (Y/N): ');
    print('Customer: $customer');
    showMenu();

    int totalItems = 0;
    double gross = 0;

    while (true) {
      final code = readLine('Enter product code (0 to finish): ');
      if (code == null || code == '0') break;

      double? price;
      switch (code) {
        case '101':
          price = 850.00;
          break;
        case '102':
          price = 450.00;
          break;
        case '103':
          price = 650.00;
          break;
        case '104':
          price = 1200.00;
          break;
        case '105':
          price = 1500.00;
          break;
        default:
          print('Invalid code.');
          continue;
      }

      final qty = readWholeNumber('Quantity: ');
      if (qty == null || qty <= 0) {
        print('Invalid quantity.');
        continue;
      }

      totalItems += qty;
      gross = round2(gross + price * qty);
    }

    if (totalItems == 0) {
      print('Empty order. Cancelled.\n');
    } else {
      double discRate = 0.0;
      if (isMember && gross >= 5000) {
        discRate = 0.13;
      } else if (isMember) {
        discRate = 0.05;
      }

      final discPct = (discRate * 100).round();
      final discount = round2(gross * discRate);
      final netSubtotal = round2(gross - discount);
      final tax = round2(netSubtotal * 0.12);
      final payable = round2(netSubtotal + tax);

      double cash = 0;
      while (true) {
        final paid = readDecimal('Cash payment (Due ${pesos(payable)}): ');
        if (paid == null || paid.isNaN || !paid.isFinite || paid <= 0) {
          print('Invalid payment.');
          continue;
        }
        if (paid < payable) {
          print('Insufficient payment.');
          continue;
        }
        cash = round2(paid);
        break;
      }

      final change = round2(cash - payable);

      totalTransactions++;
      totalItemsSold += totalItems;
      grossSales = round2(grossSales + gross);
      totalDiscounts = round2(totalDiscounts + discount);
      totalSalesTax = round2(totalSalesTax + tax);
      totalSales = round2(totalSales + payable);
      if (payable > highestSale) {
        highestSale = payable;
      }

      print('\n====================================');
      print('\tABC RETAIL STORE');
      print('\tCUSTOMER RECEIPT');
      print('====================================');
      print('Transaction No. : ${receiptNum.toString().padLeft(4, '0')}');
      print('Customer        : $customer');
      print('Membership      : ${isMember ? "Member" : "Regular"}');
      print('------------------------------------');
      print('Total Items     : $totalItems');
      print('Gross Amount    : ${pesos(gross)}');
      print('Discount ($discPct%) : ${pesos(discount)}');
      print('Net Subtotal    : ${pesos(netSubtotal)}');
      print('Sales Tax (12%) : ${pesos(tax)}');
      print('------------------------------------');
      print('TOTAL PAYABLE   : ${pesos(payable)}');
      print('Cash Payment    : ${pesos(cash)}');
      print('CHANGE          : ${pesos(change)}');
      print('====================================');
      print('\tThank you for shopping!');
      print('====================================\n');

      receiptNum++;
    }

    if (!readYesNo('Process another customer? (Y/N): ')) {
      break;
    }
    print('');
  }

  final averageSale =
      totalTransactions > 0 ? round2(totalSales / totalTransactions) : 0.0;

  print('\n====================================');
  print('\tEND-OF-SESSION SALES');
  print('====================================');
  print('Total Transactions : $totalTransactions');
  print('Total Items Sold   : $totalItemsSold');
  print('Gross Sales        : ${pesos(grossSales)}');
  print('Total Discounts    : ${pesos(totalDiscounts)}');
  print('Total Sales Tax    : ${pesos(totalSalesTax)}');
  print('Total Sales        : ${pesos(totalSales)}');
  print('Average Sale       : ${pesos(averageSale)}');
  print('Highest Sale       : ${pesos(highestSale)}');
  print('====================================');
}