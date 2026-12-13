// PLAYER CLASS
class Player {
  float x;
  float y;
  float w;
  float h;
  float speed;

  boolean up;
  boolean down;
  boolean left;
  boolean right;

  Player(float startX, float startY) {
    x = startX;
    y = startY;
    // Collision area roughly matches the visible spaceship sprite.
    w = 68;
    h = 60;
    speed = 5.5;

    up = false;
    down = false;
    left = false;
    right = false;
  }

  void move() {
    if (up){
    y -= speed;
  }
    if (down){ 
      y += speed;
    }
    if (left) {
      x -= speed;
    }
    if (right){
      x += speed;
    }

    x = constrain(x, w / 2, width - w / 2);
    y = constrain(y, h / 2, height - h / 2);
  }
  
// Display player
  void display() {
    imageMode(CENTER);
    if (spaceshipSprite != null) {
      image(spaceshipSprite, x, y, 76, 68);
    } else {
      // Fallback in case the sprite cannot be loaded.
      noStroke();
      fill(60, 190, 255);
      triangle(x, y - h / 2, x - w / 2, y + h / 2,
               x + w / 2, y + h / 2);
    }
  }
}
