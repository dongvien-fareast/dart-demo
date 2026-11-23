class PhanSo {
  int _tu;
  int _mau;

  PhanSo(this._tu, this._mau);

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

    var p1 = PhanSo(2,3);
    var p2 = PhanSo(5,6);

    p1.display();
    p2.display();

    var re = p1.cong(p2);
    print("${re._tu} / ${re._mau}");
}