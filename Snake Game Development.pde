int rectLength = 80;

int snakeX, snakeY, dia;
int movementX, movementY;

int score = 0;

float grapeX, grapeY;
int pGrapeX = (int)random(1, 19);
int pGrapeY = (int)random(2, 19);

boolean welcome = false;
boolean lose = false;
boolean congrats = false;

int countBody;
int[] bodyX;
int[] bodyY;

void setup() {
  size(800, 800);
  welcomeScreen();
  shiftRestart();
}

void draw() {
  frameRate(5);
  background(#FC7F00);
  drawGrid();
  drawFruit(grapeX, grapeY);

  //welcomescreen
  if (welcome) {
    gameLogic();
    hitBoundary();
    Snake();
  } else {
    welcomeScreen();
  }

  //gameover
  if (lose) {
    if (keyCode == SHIFT) {
      shiftRestart();
      gameLogic();
      hitBoundary();
      Snake();
    } else {
      gameOver();
    }
  }

  //gamewin
  if (congrats) {
    if (keyCode == SHIFT) {
      shiftRestart();
      gameLogic();
      hitBoundary();
      Snake();
    } else {
      gameWin();
    }
  }

  //show score
  fixedGrape();
  scoreBoard();
}

void welcomeScreen() {
  background(#FC7F00);
  drawGrid();

  noStroke();
  fill(#078942);
  rect(rectLength * 2.5, rectLength * 3, rectLength * 5, rectLength * 4);

  String welcome = "WELCOME TO SNAKE";
  String game = "Game Instructions:";
  String star = "**********************************************";
  String use = "Use LEFT, RIGHT, UP, DOWN to move.";
  String eat = "Eat 10 apples to win.";
  String press = "Press SHIFT to start.";

  textSize(16);
  fill(255);
  text(welcome, rectLength * 4.1, rectLength * 3.5);
  text(game, rectLength * 3, rectLength * 4.15);
  text(star, rectLength * 3, rectLength * 4.5);
  text(use, rectLength * 3, rectLength * 4.85);
  text(eat, rectLength * 3, rectLength * 5.65);
  text(press, rectLength * 3, rectLength * 6.5);
}

void drawGrid() {
  noStroke();
  rect(20, 60, 760, 720);

  int count = 0;

  for (int y = 60; y < height - 20; y += 40) {
    for (int x = 20; x < width - 20; x += 40) {
      boolean colourChange = (count++) % 2 == 0;
      drawCell(x, y, colourChange);
    }
  }
}

void drawCell(float x, float y, boolean colour) {
  if (colour) {
    fill(#FFE3C6);
  } else {
    fill(#FFAE5D);
  }
  rect(x, y, 40, 40);
}

void Snake() {
  strokeWeight(1);
  stroke(0);
  fill(#84B72E);
  circle(snakeX, snakeY, dia);
  circle(snakeX + 9, snakeY - 3, 4);
  circle(snakeX + 9, snakeY + 3, 4);
  fill(255);
  ellipse(snakeX - 6, snakeY - 10, 15, 13);
  ellipse(snakeX - 6, snakeY + 10, 15, 13);
  fill(0);
  circle(snakeX - 3, snakeY - 10, 7);
  circle(snakeX - 3, snakeY + 10, 7);
  strokeWeight(2);
  stroke(#B21800);
  line(snakeX + 18, snakeY, snakeX + 35, snakeY);
}

void keyPressed() {
  if (keyCode == SHIFT) {
    welcome = true;

    movementX = 40;
    movementY = 0;
  }

  if (keyCode == UP && movementY != 40) {
    movementX = 0;
    movementY = -40;
  } else if (keyCode == DOWN && movementY != -40) {
    movementX = 0;
    movementY = 40;
  } else if (keyCode == LEFT && movementX != 40) {
    movementX = -40;
    movementY = 0;
  } else if (keyCode == RIGHT && movementX != -40) {
    movementX = 40;
    movementY = 0;
  }
}

void gameLogic() {
  //snake movement
  snakeX += movementX;
  snakeY += movementY;

  //gameover
  hitBoundary();

  //gamewin
  if (score == 10) {
    gameWin();
    congrats = true;
    snakeX -= movementX;
    snakeY -= movementY;
  }

  //positions of body
  for (int i = countBody - 1; i > 0; i--) {
    bodyX[i] = bodyX[i - 1];
    bodyY[i] = bodyY[i - 1];
  }

  //link snake head and body
  bodyX[0] = snakeX;
  bodyY[0] = snakeY;

  //snake eat grape
  if (snakeX == grapeX && snakeY == grapeY) {
    score++;
    countBody++;

    int[] bodyX2 = new int[countBody];
    int[] bodyY2 = new int[countBody];

    for (int i = 0; i < countBody - 1; i++) {
      bodyX2[i] = bodyX[i];
      bodyY2[i] = bodyY[i];
    }

    bodyX2[countBody - 1] = bodyX[countBody - 2];
    bodyY2[countBody - 1] = bodyY[countBody - 2];

    bodyX = bodyX2;
    bodyY = bodyY2;

    placeGrape();
  }

  //body shape
  for (int i = 0; i < countBody; i++) {
    strokeWeight(1);
    stroke(0);
    fill(#84B72E);
    ellipse(bodyX[i], bodyY[i], 40, 40);
  }
}

void gameOver() {
  background(#FC7F00);
  drawGrid();
  Snake();

  noStroke();
  fill(#078942);
  rect(rectLength * 2.5, rectLength * 3, rectLength * 5, rectLength * 4);

  String gameOver = "GAME OVER";
  String star = "**********************************************";
  String pressRestart = "Press SHIFT to restart.";

  textSize(16);
  fill(255);
  text(gameOver, rectLength * 3, rectLength * 4);
  text(star, rectLength * 3, rectLength * 4.5);
  text("Score:  " + score, rectLength * 3, rectLength * 5);
  text(pressRestart, rectLength * 3, rectLength * 6);
}

void hitBoundary() {

  if (snakeX < 0) {
    snakeX = 0;
    gameOver();
  } else if (snakeX > width) {
    snakeX = width;
    gameOver();
  }

  if (snakeY < 0) {
    snakeY = 0;
    gameOver();
  } else if (snakeY > height) {
    snakeY = height;
    gameOver();
  }
  
  if (snakeX < 0 || snakeX > width || snakeY < 0 || snakeY > height) {
    lose = true;
  }
}

void shiftRestart() {
  snakeX = 40;
  snakeY = 400;
  dia = 55;

  grapeX = pGrapeX * 40.0;
  grapeY = pGrapeY * 40.0;

  movementX = 40;
  movementY = 0;

  score = 0;

  lose = false;
  congrats = false;

  countBody = 1;

  bodyX = new int[countBody];
  bodyY = new int[countBody];

  for (int i = 0; i < countBody; i++) {
    bodyX[i] = snakeX - i;
    bodyY[i] = snakeY;
  }
}

void drawFruit(float randomX, float randomY) {
  noStroke();
  fill(#7600FF);
  circle(randomX, randomY, 40);
  stroke(#078942);
  strokeWeight(5);
  line(randomX, randomY - 25, randomX, randomY - 10);
}

void placeGrape() {
  pGrapeX = (int)random(1, 19);
  pGrapeY = (int)random(2, 19);

  grapeX = pGrapeX * 40.0;
  grapeY = pGrapeY * 40.0;
}

void scoreBoard() {
  fill(0);
  textSize(30);
  textAlign(LEFT);
  text(score, 70, 40);
  fixedGrape();
}

void fixedGrape() {
  noStroke();
  fill(#7600FF);
  circle(40, 30, 40);
  stroke(#078942);
  strokeWeight(5);
  line(40, 0, 40, 20);
}

void gameWin() {
  background(#FC7F00);
  drawGrid();

  noStroke();
  fill(#078942);
  rect(rectLength * 2.5, rectLength * 3, rectLength * 5, rectLength * 4);

  String won = "Congratulations! You won.";
  String star = "**********************************************";
  String fullScore = "Score:   10";
  String pressRestart = "Press SHIFT to restart.";

  textSize(16);
  fill(255);
  text(won, rectLength * 3, rectLength * 4);
  text(star, rectLength * 3, rectLength * 4.5);
  text(fullScore, rectLength * 3, rectLength * 5);
  text(pressRestart, rectLength * 3, rectLength * 6);
}
