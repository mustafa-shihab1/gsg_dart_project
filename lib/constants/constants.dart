import 'dart:math';

import '../models/player.dart';
import '../models/stadium.dart';
import '../models/team.dart';
import '../models/trainer.dart';

class Constants {
  static const List<String> availableStrategies = [
    'Offensive',
    'Defensive',
    'Balanced',
    'CounterAttack',
    'Pressing',
    'ParkTheBus',
  ];
  // The following map defines the effectiveness of each strategy against others
  static const Map<String, Map<String, int>> strategyMatrix = {
    'Offensive': {
      'Offensive': 0,
      'Defensive': -5,
      'Balanced': 3,
      'CounterAttack': -2,
      'Pressing': 5,
      'ParkTheBus': -8,
    },
    'Defensive': {
      'Offensive': 10,
      'Defensive': 0,
      'Balanced': 5,
      'CounterAttack': 3,
      'Pressing': -3,
      'ParkTheBus': 2,
    },
    'Balanced': {
      'Offensive': -3,
      'Defensive': -2,
      'Balanced': 7,
      'CounterAttack': 4,
      'Pressing': 0,
      'ParkTheBus': 1,
    },
    'CounterAttack': {
      'Offensive': 4,
      'Defensive': -2,
      'Balanced': 1,
      'CounterAttack': 0,
      'Pressing': -1,
      'ParkTheBus': 3,
    },
    'Pressing': {
      'Offensive': -4,
      'Defensive': 5,
      'Balanced': 2,
      'CounterAttack': 3,
      'Pressing': 0,
      'ParkTheBus': 4,
    },
    'ParkTheBus': {
      'Offensive': 8,
      'Defensive': -1,
      'Balanced': 2,
      'CounterAttack': -3,
      'Pressing': -5,
      'ParkTheBus': 0,
    },
  };

  // Generates a list of opponent teams for the tournament.
  static List<Team> generateOpponentTeams() {
    // List of opponent team names.
    List<String> names = [
      "Real Madrid",
      "Barcelona",
      "Bayern Munich",
      "Liverpool",
      "PSG",
      "Man City",
      "Man United",
    ];
    return names.map((name) {
      return Team(
        name: name,
        // Each team has a trainer with a randomly selected strategy.
        trainer: Trainer(
          name: "$name Coach",
          strategy:
              Constants.availableStrategies[Random().nextInt(
                Constants.availableStrategies.length,
              )],
        ),
        // Each team has random 11 players with different names.
        players: List.generate(
          11,
          (i) => Player(id: i + 1, name: "$name Player${i + 1}"),
        ),
        // Each team has a stadium with a random weather condition and altitude.
        stadium: Stadium(
          name: "$name Stadium",
          location: "City",
          weather: [
            "Rainy",
            "Snowy",
            "Windy",
            "Hot",
            "Sunny",
          ][Random().nextInt(5)],
          altitude: Random().nextInt(2000),
        ),
      );
    }).toList();
  }
}
