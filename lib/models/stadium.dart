class Stadium {
  String name;
  String location;
  final String weather;
  final int altitude;
  Stadium({
    required this.name,
    required this.location,
    required this.weather,
    required this.altitude,
  });

  // Calculates environmental penalty based on weather and altitude,
  // The higher the penalty value, the more it negatively impacts player performance.
  // This penalty will be subtracted proportionally from the team's total power.
  double getEnvironmentalPenalty() {
    double penalty = 0;
    switch (weather.toLowerCase()) {
      case 'rainy':
        penalty += 0.05;
        break;
      case 'snowy':
        penalty += 0.10;
        break;
      case 'windy':
        penalty += 0.03;
        break;
      case 'hot':
        penalty += 0.07;
        break;
    }
    if (altitude > 1000) penalty += 0.05;
    return penalty;
  }
}
