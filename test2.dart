class ProductManagement {
  List<Product> _ds = [];
  void add(Product p) {
    this._ds.add(p);
  }

  void display() {
    for(var x in this._ds) {
      x.display();
    }
  }
  void sort() {
    this._ds.sort((p1,p2) => -p1._price.compareTo(p2._price));
  }
}

abstract class Product {
  int _id;
  String _name;
  double _price;
  Product(this._id, this._name, this._price);

  void display();
}

class Book extends Product{
  int _num;
  Book(int id, String name, double price, this._num) : super(id, name, price);

  void display() {
    print('$_id, $_name, $_price, $_num');
  }
}

class Dics extends Product{
  double _duration;
  Dics(int id, String name, double price, this._duration) : super(id, name, price);

  void display() {
    print('$_id, $_name, $_price, $_duration');
  }
}

void main() {
  var pm = ProductManagement();
  pm.add(Book(1,"A",10000,100));
  pm.add(Book(2,"B",50000,100));
  pm.add(Book(3,"C",30000,100));
  pm.add(Book(4,"D",60000,100));
  pm.add(Book(5,"E",20000,100));

  pm.display();
  print("_____________________");
  pm.sort();
  pm.display();
}

