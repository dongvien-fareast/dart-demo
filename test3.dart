import 'dart:math';
Future<int> generateNumber() {
  return Future.delayed(Duration(seconds: 3), () {
      return Random().nextInt(100);
  });
}

void showResult() async{
  int x = await generateNumber();
  print(x);
}
void main() {
  print("-- Method1");
  generateNumber().then((data) {
    print(data);
  });
  print("-- Method2");
  showResult();
}

