import 'dart:math';

class Player {
  int id;
  String name;
  int power;
  Player({required this.id, required this.name})
    : power = Random().nextInt(100);
}
