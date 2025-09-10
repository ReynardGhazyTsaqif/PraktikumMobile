void main(List<String> arguments) {
  // list
  List<String> fruits = ['Apel', 'Alpukat', 'Nanas', 'Mangga', 'Pisang'];
  print(fruits.toString());

  // manipulasi list
  fruits.add('Jeruk');
  print(fruits.toString());

  fruits.remove('Alpukat');
  print(fruits.toString());

  fruits[0] = 'Semangka';
  print(fruits.toString());

  fruits.sort();
  print(fruits.toString());

  fruits.shuffle();
  print(fruits.toString());

  print(fruits.length);
  print(fruits.first);
  print(fruits.last);
  print(fruits.contains('Mangga'));
  print(fruits.indexOf('Pisang'));
  print(fruits.isEmpty);
  print(fruits.isNotEmpty);
}
