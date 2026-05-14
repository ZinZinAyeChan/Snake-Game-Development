# 🐍 Snake Game — Processing (Java)

A fully playable Snake game built in Processing (Java) as part of COMP1000 Introduction to Computer Programming at Macquarie University. The player guides a snake around a chequered grid, eating grapes to grow and score points.

---

## 🎮 Gameplay

- Press **SHIFT** to start from the welcome screen
- Navigate the snake using the **arrow keys**
- Eat **10 grapes** to win — each one grows the snake's body
- Hit a boundary and it's **game over**
- Press **SHIFT** to restart at any time

---

## ✨ Features

| Feature | Description |
|---|---|
| Welcome screen | Instructions panel on launch — SHIFT to start |
| Chequered grid | 800×800 canvas with a nested-loop drawn alternating grid |
| Snake movement | Arrow key controlled, 5 cells/sec, collision prevention (no reversing) |
| Custom snake design | Hand-drawn snake head with eyes, pupils and tongue using primitives |
| Grape (fruit) | Randomly placed on the grid, repositions on each eat |
| Growing body | Snake gains a segment per grape eaten, stored using arrays |
| Boundary collision | Game over on hitting any edge, with score display |
| Win condition | Win screen after eating 10 grapes |
| Score tracker | Live score displayed in the top bar with a grape icon |
| Restart | SHIFT resets all state from game over or win screen |

---

## 🛠️ Built With

- [Processing](https://processing.org/) — Java-based creative coding environment
- Pure Processing drawing primitives — no external libraries

---

## 🚀 How to Run

1. Install [Processing](https://processing.org/download)
2. Open `Snake_Game_Development.pde` in the Processing IDE
3. Click **Run** (▶)
4. Press **SHIFT** to start

---

## 📁 Project Structure

```
Snake_Game_Development.pde    # Single-file Processing sketch (all logic and drawing)
```

---

## 🧠 Concepts Demonstrated

- Game state management (welcome / playing / game over / win)
- Arrow key input and direction control
- Collision detection (boundary and self-collision prevention)
- Dynamic array resizing for snake body segments
- Nested loops for procedural grid drawing
- Procedural shape drawing with primitives
- Score tracking and HUD rendering
