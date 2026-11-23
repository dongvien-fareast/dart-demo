import 'dart:io';
import 'dart:math';
void main() {
  // print("ax+b = 0");
  // stdout.write("Enter a:");
  // double a = double.parse(stdin.readLineSync()!);
  // stdout.write("Enter b:");
  // double b = double.parse(stdin.readLineSync()!);
  // if (a == 0) {
  //   if (b == 0) {
  //     print("Infinity solution");
  //   } else {
  //     print("No solution");
  //   }
  // } else {
  //   double x = -b / a;
  //   print("x=$x");
  // }

  // for(int i = 0; i<=10 ; i++) {
  //   print("2 * ${i} = ${i*2}");
  // }
 
  stdout.write("Enter n:");
  int n = int.parse(stdin.readLineSync()!);
  stdout.write("Enter x:");
  double x = double.parse(stdin.readLineSync()!);
  List<int> a = List.filled(n+1,0);
  for(int i=0;i<=n;i++) {
    stdout.write("Enter a$i:");
    a[i] = int.parse(stdin.readLineSync()!);
  }
  double f = 0;
  for(int i=0; i<=n; i++) {
    f += a[i] * pow(x,i);
  }
  print("f($x) = $f");

  var p1 = (4,5);
  var p2= (5,6);

  

  var t = (p1.$1 * p2.$2) + (p2.$1 + p1.$2);
  var m = p1.$2 * p2.$2;

  print("Result: ${t} / ${m}");

}
