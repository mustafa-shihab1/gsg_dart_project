import 'dart:io';

import 'package:gsg_dart_project/constants/constants.dart';
import 'package:gsg_dart_project/models/player.dart';
import 'package:gsg_dart_project/models/stadium.dart';
import 'package:gsg_dart_project/models/team.dart';
import 'package:gsg_dart_project/models/trainer.dart';
import 'package:gsg_dart_project/models/match.dart';

void main() {
  print("UEFA Champions League - Quarter Finals!");

  // My team information input
  stdout.write("Enter your team name: ");
  String myTeamName = stdin.readLineSync() ?? "MyTeam";
  stdout.write("Enter your trainer's name: ");
  String myTrainerName = stdin.readLineSync() ?? "Coach";

  print("Choose your strategy:");
  for (int i = 0; i < Constants.availableStrategies.length; i++) {
    print("${i + 1}. ${Constants.availableStrategies[i]}");
  }
  int strategyChoice = int.parse(stdin.readLineSync() ?? "1");
  String chosenStrategy = Constants.availableStrategies[strategyChoice - 1];

  // generate random players for my team
  List<Player> myPlayers = List.generate(
    11,
    (i) => Player(id: i + 1, name: "Player${i + 1}"),
  );

  // Stadium information input
  stdout.write("Enter your stadium name: ");
  String stadiumName = stdin.readLineSync() ?? "My Stadium";

  stdout.write("Enter your stadium location: ");
  String stadiumLocation = stdin.readLineSync() ?? "My City";

  print("Choose weather condition:");
  List<String> weatherOptions = ["Sunny", "Rainy", "Snowy", "Windy", "Hot"];
  for (int i = 0; i < weatherOptions.length; i++) {
    print("${i + 1}. ${weatherOptions[i]}");
  }
  int weatherChoice = int.parse(stdin.readLineSync() ?? "1");
  String stadiumWeather = weatherOptions[weatherChoice - 1];

  stdout.write("Enter stadium altitude (in meters): ");
  int stadiumAltitude = int.tryParse(stdin.readLineSync() ?? "0") ?? 0;

  Stadium myStadium = Stadium(
    name: stadiumName,
    location: stadiumLocation,
    weather: stadiumWeather,
    altitude: stadiumAltitude,
  );

  // Create MyTeam according to the previous inputs
  Team myTeam = Team(
    name: myTeamName,
    trainer: Trainer(name: myTrainerName, strategy: chosenStrategy),
    players: myPlayers,
    stadium: myStadium,
  );

  // Add the other participant teams to the championship
  List<Team> teams = [myTeam];
  teams.addAll(Constants.generateOpponentTeams());

  // First Round
  print("\n==== Quarter Finals ====");
  List<Team> quarterWinners = Match.playRound(teams);

  print("\n==== Semi Finals ====");
  List<Team> semiWinners = Match.playRound(quarterWinners);

  print("\n==== Final ====");
  List<Team> finalWinner = Match.playRound(semiWinners);

  // Get the winner
  print("\n🏆 Champion: ${finalWinner.first.name}");
}
