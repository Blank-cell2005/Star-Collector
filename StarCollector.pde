// STAR COLLECTOR

Player player;
ArrayList<FallingObject> objects;

PImage spaceshipSprite;
PImage meteorSprite;

int score;
int lives;
int gameState; // 0 = playing, 1 = won, 2 = lost
int spawnTimer;

void setup() {
  size(700, 500);
  smooth();

  // These files must be inside the sketch's data folder.
  spaceshipSprite = loadImage("spaceship_sprite.png");
  meteorSprite = loadImage("meteor_sprite.png");

  // Show a clear message in the Processing console if an image is missing.
  if (spaceshipSprite == null) {
    println("ERROR: spaceship_sprite.png was not found in the data folder.");
  }
  if (meteorSprite == null) {
    println("ERROR: meteor_sprite.png was not found in the data folder.");
  }

  startGame();
}

void draw() {
  drawSpaceBackground();

  if (gameState == 0) {
    updateGame();
  }

  // Draw any object still on screen.
  for (int i = 0; i < objects.size(); i++) {
    objects.get(i).display();
  }

  player.display();
  drawHUD();
// What happens when you win or lose
  if (gameState == 1) {
    drawEndScreen("YOU WIN!", "You collected 100 stars!");
  } else if (gameState == 2) {
    drawEndScreen("GAME OVER", "You ran out of lives.");
  }
}

// Start game setting
void startGame() {
  player = new Player(width / 2, height - 65);
  objects = new ArrayList<FallingObject>();
  score = 0;
  lives = 4;
  spawnTimer = 0;
  gameState = 0;
}

void updateGame() {
  player.move();
  spawnTimer++;

  // Objects spawn more frequently as the score increases.
  int spawnRate = max(14, 32 - score);

  if (spawnTimer >= spawnRate) {
    // 55% chance of a star; 45% chance of a meteor.
    boolean star = random(1) < 0.55;

    objects.add(new FallingObject(
      random(30, width - 30), -30, star
    ));
    spawnTimer = 0;
  }

  for (int i = objects.size() - 1; i >= 0; i--) {
    FallingObject obj = objects.get(i);
    obj.move();

    if (obj.touches(player)) {
      if (obj.isStar) {
        score++;
        if (score >= 100) {
          gameState = 1;
        }
      } else {
        lives--;
        if (lives <= 0) {
          gameState = 2;
        }
      }
      // Remove objects offscreen
      objects.remove(i);
    } else if (obj.offScreen()) {
      objects.remove(i);
    }

    // Stop processing collisions once the game has ended.
    if (gameState != 0) {
      break;
    }
  }
}

// Draw background
void drawSpaceBackground() {
  background(8, 12, 35);
  noStroke();
  fill(220);
  for (int i = 0; i < 55; i++) {
    float x = (i * 97) % width;
    float y = (i * 53) % height;
    ellipse(x, y, 2, 2);
  }
}

// Player's status
void drawHUD() {
  fill(255);
  textAlign(LEFT, TOP);
  textSize(18);
  text("Stars: " + score + " / 100", 18, 15);
  text("Lives: " + lives, 18, 42);

  textAlign(RIGHT, TOP);
  textSize(13);
  text("Move: Arrow keys or W / A / S / D", width - 18, 18);
}

// End screen
void drawEndScreen(String heading, String message) {
  fill(0, 0, 0, 190);
  rect(0, 0, width, height);

  textAlign(CENTER, CENTER);
  fill(255);
  textSize(42);
  text(heading, width / 2, height / 2 - 65);

  textSize(19);
  text(message, width / 2, height / 2 - 15);

 // Restart button
  rectMode(CENTER);
  fill(45, 150, 220);
  rect(width / 2, height / 2 + 55, 160, 48, 10);
  fill(255);
  textSize(18);
  text("RESTART", width / 2, height / 2 + 55);
  rectMode(CORNER);

  textSize(13);
  fill(220);
  text("Or press R on your keyboard", width / 2, height / 2 + 105);
}

void keyPressed() {
  if (key == 'r' || key == 'R') {
    startGame();
  }
  
    if (keyCode ==UP ) {
    player.up= true;
  } else if (keyCode == DOWN) {
    player.down = true;
  }
  if (key == 'w' || key == 'W') {
    player.up = true;
  } else if (key == 'a' || key == 'S') {
    player.down = true;
  }
  if (keyCode == LEFT) {
    player.left = true;
  } else if (keyCode == RIGHT) {
    player.right = true;
  }

  if (key == 'a' || key == 'A') {
    player.left = true;
  } else if (key == 'd' || key == 'D') {
    player.right = true;
  }
}

void keyReleased() {
   if (keyCode == UP || key == 'w' || key == 'W') {
    player.up = false;
  }
    if (keyCode == DOWN || key == 's' || key == 'S') {
    player.down = false;
   }
  if (keyCode == LEFT || key == 'a' || key == 'A') {
    player.left = false;
  }
  if (keyCode == RIGHT || key == 'd' || key == 'D') {
    player.right = false;
  }
}

void mousePressed() {
  if (gameState != 0) {
    float buttonX = width / 2;
    float buttonY = height / 2 + 55;
    if (mouseX > buttonX - 80 && mouseX < buttonX + 80 &&
        mouseY > buttonY - 24 && mouseY < buttonY + 24) {
      startGame();
    }
  }
}
