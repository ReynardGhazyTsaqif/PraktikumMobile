void main() {
  // set
  Set<String> animals = {'Kucing', 'Anjing', 'Kelinci', 'Burung'};
  print(animals.toString());

  // manipulasi set
  animals.add('Ikan');
  print(animals.toString());

  animals.remove('Kelinci');
  print(animals.toString());

  print(animals.length);
  print(animals.contains('Anjing'));
  print(animals.isEmpty);
  print(animals.isNotEmpty);
}
