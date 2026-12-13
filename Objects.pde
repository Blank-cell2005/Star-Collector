// FALLING OBJECT CLASS
class FallingObject {
  float x;
  float y;
  float size;
  float speed;
  boolean isStar;

  FallingObject(float startX, float startY, boolean star) {
    x = startX;
    y = startY;
    isStar = star;
    //If isStar is true, set the size to 22.
    //If isStar is false, set the size to 50.
    size = isStar ? 22 : 50;
    // Objects become faster as the player collects stars.
    speed = random(3.5, 5.5) + score * 0.12;
  }
  
// Move 
  void move() {
    y += speed;
  }
  
// Display object 
  void display() {
    imageMode(CENTER);

    if (isStar) {
      noStroke();
      fill(255, 220, 40);
      drawStar(x, y, size * 0.45, size, 5);
    } else if (meteorSprite != null) {
      image(meteorSprite, x, y, 58, 53);
    } else {
       // Fallback in case the sprite cannot be loaded.
      noStroke();
      fill(235, 75, 55);
      ellipse(x, y, size, size);
    }
  }
  
// When player comes into contact with an object
  boolean touches(Player p) {
    float closestX = constrain(x, p.x - p.w / 2, p.x + p.w / 2);
    float closestY = constrain(y, p.y - p.h / 2, p.y + p.h / 2);
    return dist(x, y, closestX, closestY) < size / 2;
  }
  
// Off screen settings
  boolean offScreen() {
    return y - size / 2 > height;
  }
// Draw star
  void drawStar(float cx, float cy, float innerRadius,
                float outerRadius, int points) {
    float angle = TWO_PI / points;
    float halfAngle = angle / 2.0;

    beginShape();
    for (float a = -HALF_PI; a < TWO_PI - HALF_PI; a += angle) {
      vertex(cx + cos(a) * outerRadius,
             cy + sin(a) * outerRadius);
      vertex(cx + cos(a + halfAngle) * innerRadius,
             cy + sin(a + halfAngle) * innerRadius);
    }
    endShape(CLOSE);
  }
}
