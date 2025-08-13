import 'dart:math';

class Trainer {
  String name;
  int experience;
  String strategy;
  Trainer({required this.name, required this.strategy})
    : experience = Random().nextInt(100);
}
