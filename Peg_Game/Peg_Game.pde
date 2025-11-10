float xPos;
float yPos;

float peg1X, peg1Y;
float peg2X, peg2Y;
float peg3X, peg3Y;
 
float vx;
float vy;
 
float radius;
 
float pegRadius;
 
boolean inPlayMode;

int movingPeg = 0;

int bounceCount = 0;

void drawAimingLine() {
  stroke(0);
  line(xPos, yPos, mouseX, mouseY);
}

void drawPegs() {
    circle(peg1X, peg1Y, 2 * pegRadius);
    circle(peg2X, peg2Y, 2 * pegRadius);
    circle(peg3X, peg3Y, 2 * pegRadius);
}

void drawBall () {
  noStroke();
  fill(0, 0, 255);
  circle(xPos, yPos, 2 * radius);
}

void checkRebounds() {
    if (xPos - radius < 0 || xPos + radius > width) {
      vx = -vx;
      bounceCount++;
    }
    
    if (yPos - radius < 0 || yPos + radius > height) {
      vy = -vy;
      bounceCount++;
    }
}

void drawFlower(float x, float y, float fiameter) {
  float fradius = fiameter/2;
  float petalRadius = fradius*1.5;
  float petalDiameter = petalRadius * 2;
  fill(#FFF290);
  circle(x, y, fiameter);
  fill(#ED4DDD);
  circle(x + fradius + petalRadius, y, petalDiameter);
  circle(x - fradius - petalRadius, y, petalDiameter);
  circle(x, y + fradius + petalRadius, petalDiameter);
  circle(x, y - fradius - petalRadius, petalDiameter);
}
  
  
void gameOverScreen() {
  background(#FFC4E6);
  fill(#490C9B);
  textAlign(CENTER, CENTER);
  textSize(40);
  text("GAME OVER!", width/2, height/2);
  textSize(20);
  fill(#D317B4);
  text("Bounce count: " + bounceCount, width/2, height-height/2.5);
  drawFlower(width/10, height/10, 30);
  drawFlower(width - width/10, height/10, 30);
  drawFlower(width/10, height - height/10, 30);
  drawFlower(width - width/10, height - height/10, 30);
  
  drawFlower(width/2, height/5, 15);
  drawFlower(width/2, height - height/5, 15);
  drawFlower(width/8, height/2, 15);
  drawFlower(width - width/8, height/2, 15);
  frameRate(0);
}

void checkCollision(float pegX, float pegY) {
  if (dist(xPos, yPos, pegX, pegY) < radius + pegRadius) {
    gameOverScreen();
  }
}

void setup() {
    size(500, 400);
    textSize(48);
 
    radius = 15;
 
    pegRadius = 10;
 
    peg1X = 250;
    peg1Y = 200;
 
    peg2X = 70;
    peg2Y = height - 24;
 
    peg3X = width - 24;
    peg3Y = 70;
 
    xPos = width - radius;
    yPos = height - radius;

    inPlayMode = false;
}

int determineMovingPeg() {
  if (inPlayMode == false) {
    if (dist(mouseX, mouseY, peg1X, peg1Y) < pegRadius) {
     movingPeg = 1;
    }
    else if (dist(mouseX, mouseY, peg2X, peg2Y) < pegRadius) {
      movingPeg = 2;
    }
    else if (dist(mouseX, mouseY, peg3X, peg3Y) < pegRadius) {
      movingPeg = 3;
    }
    else {
      movingPeg = 0;
    }
  }
  return movingPeg;
}

void mousePressed() {
  movingPeg = determineMovingPeg();
}

void mouseDragged() {
  if (movingPeg == 1) {
    peg1X = mouseX;
    peg1Y = mouseY;
  }
  if (movingPeg == 2) {
    peg2X = mouseX;
    peg2Y = mouseY;
  }
  if (movingPeg == 3) {
    peg3X = mouseX;
    peg3Y = mouseY;
  }
}

void mouseReleased() {
  if (movingPeg == 0) { 
    if (inPlayMode == false) {
      vx = (mouseX - xPos) / 50;
      vy = (mouseY - yPos) / 50;
      inPlayMode = true;
    }
  }
  else {
    movingPeg = 0;
  }
}

void draw() {
  background(255);
  fill(255, 0, 0);
  stroke(0);
  
  drawPegs();
  
  if (inPlayMode) {
    xPos += vx;
    yPos += vy;
    
    fill(#D317B4);
    textSize(20);
    text("Bounce count: " + bounceCount, width/20, height/10);
    drawBall();
    
    checkRebounds();
    checkCollision(peg1X, peg1Y);
    checkCollision(peg2X, peg2Y);
    checkCollision(peg3X, peg3Y);
  }
  
  else {
    if (movingPeg == 0) {
      drawBall();
      drawAimingLine();
    }
  }
}
