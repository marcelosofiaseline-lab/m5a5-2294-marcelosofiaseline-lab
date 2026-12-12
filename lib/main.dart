import 'dart:io';

double round2(double v) {
  return (v * 100).round() / 100;
}

String php(double a) {
  return 'PHP ${a.toStringAsFixed(2)}';
}

void main() {
  int totalTransactions = 0;
  int totalItemsSold = 0;
  double grossSales = 0;
  double totalDiscounts = 0;
  double totalSalesTax = 0;
  double totalSales = 0;
  double highestSale = 0;
  int receiptNum = 1;

  do {
    String name = '';
    while (true) {
      stdout.write('Customer name: ');
      name = (stdin.readLineSync() ?? '').trim();
      if (name.isNotEmpty) break;
        print('Name cannot be empty.');
    }

    bool isMember = false;
    while (true) {
      stdout.write('Member? (Y/N): ');
      String memInput = (stdin.readLineSync() ?? '').trim().toUpperCase();
      if (memInput == 'Y') {
        isMember = true;
        break;
      } else if (memInput == 'N') {
        isMember = false;
        break;
      } else {
        print('Enter Y or N.');
      }
    }

    int totalItems = 0;
    double gross = 0;

    print('\n--- MENU ---');
    print('101 - Keyboard (850.00)');
    print('102 - Mouse (450.00)');
    print('103 - USB Flash Drive (650.00)');
    print('104 - Headset (1200.00)');
    print('105 - Webcam (1500.00)');
    print('0 - Finish order');

    while (true) {
      stdout.write('Enter product code (0 to finish): ');
      String code = (stdin.readLineSync() ?? '').trim();

      if (code == '0') break;

      String itemName;
      double price = 0;

      switch (code) {
        case '101':
          itemName = 'Keyboard';
          price = 850.00;
          break;
        case '102':
          itemName = 'Mouse';
          price = 450.00;
          break;
        case '103':
          itemName = 'USB Flash Drive';
          price = 650.00;
          break;
        case '104':
          itemName = 'Headset';
          price = 1200.00;
          break;
        case '105':
          itemName = 'Webcam';
          price = 1500.00;
          break;
        default:
          print('Invalid code.');
          continue;
      }

      stdout.write('Quantity: ');
      int? qty = int.tryParse((stdin.readLineSync() ?? '').trim());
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
      } else {
        discRate = 0.0;
      }

      int discPct = (discRate * 100).round();
      double discount = round2(gross * discRate);
      double netSubtotal = round2(gross - discount);
      double tax = round2(netSubtotal * 0.12);
      double payable = round2(netSubtotal + tax);

      double cash = 0;
      while (true) {
        stdout.write('Cash payment (Due ${php(payable)}): ');
        double? paid = double.tryParse((stdin.readLineSync() ?? '').trim());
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

      double change = round2(cash - payable);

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
      print('Customer : $name');
      print('Membership : ${isMember ? "Member" : "Regular"}');
      print('------------------------------------');
      print('Total Items : $totalItems');
      print('Gross Amount : ${php(gross)}');
      print('Discount ($discPct%) : ${php(discount)}');
      print('Net Subtotal : ${php(netSubtotal)}');
      print('Sales Tax (12%) : ${php(tax)}');
      print('------------------------------------');
      print('TOTAL PAYABLE : ${php(payable)}');
      print('Cash Payment : ${php(cash)}');
      print('CHANGE : ${php(change)}');
      print('======================================');
      print('\tThank you for shopping!');
      print('======================================\n');
      
      receiptNum++;
    }

    String again = '';
    while (true) {
      stdout.write('Process another customer? (Y/N): ');
      again = (stdin.readLineSync() ?? '').trim().toUpperCase();
      if (again == 'Y' || again == 'N') break;
        print('Enter Y or N.');
    }
    if (again != 'Y') break;
      print('');
  } while (true);

  double averageSale = totalTransactions > 0 ? round2(totalSales / totalTransactions) : 0.0;

  print('\n====================================');
  print('\tEND-OF-SESSION SALES');
  print('====================================');
  print('Total Transactions : $totalTransactions');
  print('Total Items Sold : $totalItemsSold');
  print('Gross Sales : ${php(grossSales)}');
  print('Total Discounts : ${php(totalDiscounts)}');
  print('Total Sales Tax : ${php(totalSalesTax)}');
  print('Total Sales : ${php(totalSales)}');
  print('Average Sale : ${php(averageSale)}');
  print('Highest Sale : ${php(highestSale)}');
  print('====================================');
}