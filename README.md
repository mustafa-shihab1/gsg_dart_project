# ⚽ UEFA Champions League - Quarter Finals Simulator (Dart)

## 📌 Overview
This project is a **console-based UEFA Champions League - Quarter Finals simulator** written in **Dart**.  
It simulates matches between teams based on:
- Player power (randomized)
- Trainer's experience and strategy
- Strategy effectiveness
- Stadium conditions like weather, altitude and environmental penalties

The game follows a knockout format (Quarter Finals → Semi Finals → Final) until a champion is crowned.

---

## 🎯 Features
- User creates their own team with a chosen name, trainer, and strategy.
- User provides their **home stadium details** (name, location, weather, altitude).
- Opponent teams are generated automatically with random stats and stadiums.
- Strategy matchups affect performance using a **Strategy Matrix**.
- Weather and altitude penalize both teams according to predefined rules.
- Matches proceed in a **knockout format** until one winner remains.

---

## 🛠 How It Works
### 1. **Trainer**
- Each trainer has a name, a chosen strategy, and random experience (0–99).
- Strategies have advantages and disadvantages against others based on the **Strategy Matrix**.

### 2. **Players**
- Each team has **11 players**, each with random power (0–99).

### 3. **Stadium**
- Each stadium has:
  - Name
  - Location
  - Weather condition (`Sunny`, `Rainy`, `Snowy`, `Windy`, `Hot`)
  - Altitude (in meters)
- Weather and altitude apply a **penalty percentage** to the team's total power.

### 4. **Match Logic**
- Base score = Sum of player powers + trainer experience
- Strategy bonus/penalty is applied from the **Strategy Matrix**.
- Environmental penalty from the stadium reduces the score.
- The higher score wins; ties are resolved randomly.

---

## 📊 Example Output
```
  UEFA Champions League - Quarter Finals!
  Enter your team name: MyTeam    
  Enter your trainer's name: MyTrainer
  Choose your strategy:
  1. Offensive
  2. Defensive
  3. Balanced
  4. CounterAttack     
  5. Pressing
  6. ParkTheBus        
  > 1
  Enter your stadium name: MyStadium
  Enter your stadium location: Gaza
  Choose weather condition:
  1. Sunny
  2. Rainy
  3. Snowy
  4. Windy
  4. Windy
  5. Hot
  > 1
  Enter stadium altitude (in meters): 1000

  ==== Quarter Finals ====
  PSG [542] vs Man City [417]
  Bayern Munich [563] vs MyTeam [418]
  Liverpool [442] vs Barcelona [607]
  Real Madrid [584] vs Man United [551]

  ==== Semi Finals ====
  Real Madrid [574] vs Bayern Munich [563]
  PSG [534] vs Barcelona [599]

  ==== Final ====
  Real Madrid [571] vs Barcelona [607]

  🏆 Champion: Barcelona
```