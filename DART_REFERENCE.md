# Dart syntax reference

Use these examples to look up Dart syntax. Read your activity brief for the rules you need to implement.

## Common methods at a glance

| Syntax | Use it for | Example |
| --- | --- | --- |
| `stdin.readLineSync()` | Read one line from the terminal. It can return null. | Use `?? ''` to supply empty text when there is no line. |
| `text.trim()` | Remove spaces at the beginning and end of a String. | `'  N  '.trim()` gives `'N'`. |
| `text.toUpperCase()` | Compare text regardless of case. | `'north'.toUpperCase()` gives `'NORTH'`. |
| `text.isEmpty` | Check whether a String has zero characters. | `'  '.trim().isEmpty` is true. |
| `int.tryParse(text)` | Read a whole number. It returns null for invalid input. | `int.tryParse('12')` gives 12. `int.tryParse('3.5')` gives null. |
| `double.tryParse(text)` | Read a decimal number. It returns null if parsing fails. | `double.tryParse('3.5')` gives 3.5. |
| `number.isFinite` | Reject NaN and infinity even when parsing succeeds. | `double.infinity.isFinite` is false. |
| `number.round()` | Return the nearest integer for use in later calculations. | `12.6.round()` gives 13. |
| `number.toStringAsFixed(2)` | Show exactly two decimal places. The result is text. | `3.5.toStringAsFixed(2)` gives `'3.50'`. |
| `text.padLeft(width, fill)` | Add characters on the left until the String reaches the requested width. | `'A7'.padLeft(4, '0')` gives `'00A7'`. |
| `number.toString()` | Turn a number into text before using String methods. | `7.toString().padLeft(3, '0')` gives `'007'`. |

Call `toStringAsFixed` with a single dot. Use `round()` when you need a number to keep calculating. Use `toStringAsFixed(2)` when displaying the result.

~~~
final direction = (stdin.readLineSync() ?? '').trim().toUpperCase();
final reading = double.tryParse(text);
if (reading != null && reading.isFinite) {
  print('Recorded: $reading');
}
~~~

With `&&`, Dart checks the right condition only if the left condition is true. With `||`, Dart checks the right condition only if the left condition is false.

## Read and parse input

~~~dart
import 'dart:io';

final text = stdin.readLineSync()?.trim() ?? '';
final wholeNumber = int.tryParse(text);
final decimalNumber = double.tryParse(text);
final isFiniteNumber = decimalNumber?.isFinite ?? false;
~~~

Put the input statements inside main or another function. The parse methods return null when the text is invalid. A parsed double can still be NaN or infinite.

## Choose a branch

~~~dart
switch (direction) {
  case 'N':
    print('North');
    break;
  case 'S':
    print('South');
    break;
  default:
    print('Unknown direction');
}
~~~

An if, else if, and else chain checks conditions from top to bottom and runs the first matching branch.

## Retry or repeat

~~~dart
int? laps;
while (laps == null) {
  stdout.write('Enter a whole number of laps: ');
  laps = int.tryParse(stdin.readLineSync()?.trim() ?? '');
}
~~~

A while loop can run zero times. A do-while loop runs its body once before it checks the condition.

~~~dart
var lap = 0;
do {
  lap += 1;
  print('Lap $lap');
} while (lap < 3);
~~~

## Round and display

~~~dart
final roundedAmount = (12.346 * 100).round() / 100;
final display = roundedAmount.toStringAsFixed(2);
~~~

The first line rounds the amount to 12.35 and leaves it as a number for later calculations. The second line produces text for display.
