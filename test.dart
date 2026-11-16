import 'dart:io';

void main() {
  print("ax+b = 0");
  stdout.write("Enter a:");
  double a = double.parse(stdin.readLineSync()!);
  stdout.write("Enter b:");
  double b = double.parse(stdin.readLineSync()!);
  if (a == 0) {
    if (b == 0) {
      print("Infinity solution");
    } else {
      print("No solution");
    }
  } else {
    double x = -b / a;
    print("The value of x=$x");
  }
}
