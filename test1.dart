import 'dart:math';
class PhanSo {
  int _tu;
  int _mau;

  PhanSo(this._tu, this._mau);

  int get tu => this._tu;
  int get mau => this._mau;

  void set tu(int t) => this._tu = tu;
  void set mau(int m) => this._mau = mau;

  static int ucln(int a, int b) {
    
    a = a.abs();
    b = b.abs();
    while (a!=b) {
      if(a >b) 
        a -= b;
      else  
        b -= a;
    }
    return a;
  }

  PhanSo rutgon() {
    int u = ucln(this._tu, this._mau);
    return PhanSo(this._tu~/u, this._mau~/u); 
  }

  void display() {
    print('${this._tu} / ${this._mau}');
  }

  PhanSo cong(PhanSo p) {
    int t = this._tu * p._mau + this._mau * p._tu;
    int m = this._mau * p._mau;

    return PhanSo(t,m);
  }  
}

void main() {

    // var p1 = PhanSo(2,3);
    // p1.tu = 5;
    // var p2 = PhanSo(5,6);
    // p2.mau = 5;

    // p1.display();
    // p2.display();

    // var re = p1.cong(p2);
    
    // print("${re._tu} / ${re._mau}");
  
  var a = {
    PhanSo(2,3),
    PhanSo(-4,5),
    PhanSo(6,-8),
    PhanSo(-6,-20)
  };

  var t = new PhanSo(0,1);

  for(var x in a) {
    t = t.cong(x);
  }
  t.display();
  t.rutgon().display();

}