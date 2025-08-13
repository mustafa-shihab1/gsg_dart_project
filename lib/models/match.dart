import 'dart:math';

import '../constants/constants.dart';
import 'team.dart';

class Match {
  Team team1;
  Team team2;
  Match({required this.team1, required this.team2});

  // Plays the match and returns the winning team
  Team play() {
    int team1Score = calculateTeamScore(team1, team2);
    int team2Score = calculateTeamScore(team2, team1);

    print("${team1.name} [$team1Score] vs ${team2.name} [$team2Score]");

    if (team1Score > team2Score) return team1;
    if (team2Score > team1Score) return team2;

    // In case of a tie, it randomly select a winner
    return Random().nextBool() ? team1 : team2;
  }

  // Calculates the score for a given team against an opponent based on total power, strategy bonus, and stadium penalty
  int calculateTeamScore(Team team, Team opponent) {
    int baseScore = team.getTotalPower();
    int strategyBonus =
        Constants.strategyMatrix[team.trainer.strategy]?[opponent
            .trainer
            .strategy] ??
        0;
    double penalty = team.stadium.getEnvironmentalPenalty();
    return (baseScore + strategyBonus - (baseScore * penalty)).toInt();
  }

  // Plays a round of matches and returns the winning teams of each round
  static List<Team> playRound(List<Team> teams) {
    teams.shuffle();
    List<Team> winners = [];
    for (int i = 0; i < teams.length; i += 2) {
      // Here we save the winner of each match, to determine the next round's matchups
      winners.add(Match(team1: teams[i], team2: teams[i + 1]).play());
    }
    return winners;
  }
}
