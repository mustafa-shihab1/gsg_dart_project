import 'player.dart';
import 'stadium.dart';
import 'trainer.dart';

class Team {
  String name;
  Trainer trainer;
  List<Player> players;
  Stadium stadium;
  Team({
    required this.name,
    required this.trainer,
    required this.players,
    required this.stadium,
  });
  // To calculate the total power of the team ( all players' power + trainer's experience)
  int getTotalPower() =>
      players.fold(0, (sum, p) => sum + p.power) + trainer.experience;
}
