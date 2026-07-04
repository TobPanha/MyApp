class Snackmodel {
  String name;
  double price;
  String image;
  Snackmodel({required this.name, required this.price, required this.image});
}

List<Snackmodel> list = [
  Snackmodel(name: 'Combo1', price: 5.00, image: 'asset/Combo/combo1.png'),
  Snackmodel(name: 'Combo2', price: 4.50, image: 'asset/Combo/combo2.png'),
  Snackmodel(name: 'Combo3', price: 4.80, image: 'asset/Combo/combo3.png'),
  Snackmodel(name: 'Combo4', price: 5.50, image: 'asset/Combo/combo4.png'),
  Snackmodel(name: 'Combo6', price: 6.50, image: 'asset/Combo/combo6.png'),
];