import 'dart:io';

String? readLine(String label) {
  stdout.write(label);
  return stdin.readLineSync()?.trim();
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

void showMenu() {
  print('Product menu');
  // TODO: Display the product codes, names, and prices from the brief.
  print('0 Finish order');
}

void main() {
  print('ABC RETAIL STORE');
  final customer = readLine('Customer name: ');
  if (customer == null) return;

  print('Customer: $customer');
  showMenu();
  // Step 1: Complete the menu, then read a product code and quantity.
  // The input helpers parse numbers. Your logic decides which values to retry.

  // TODO: Validate the name and membership status.
  // TODO: Use a switch to look up the product and validate the quantity.
  // TODO: Repeat ordering and handle empty orders, then calculate the discount, tax, and amount due.
  // TODO: Validate payment, print a receipt, and record the completed sale.
  // TODO: Repeat for each customer and print the closing sales report.
}
