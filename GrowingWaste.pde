


void setup ()
{
  size(1200, 800);
  background(#87CEEB);
  rectMode(CENTER);
  noStroke();
  fill(#4D3210);
  rect(600, 800, 95, 600);
  fill(#6B8050);
  rect(600, 780, 500, 40);
}


void draw()
{
  stroke(#4D3210);
  strokeWeight(15);
  
  PVector leftend = drawBranch(600, 600, 150, radians(-140));
  PVector rightend = drawBranch(600, 600, 150, radians(-40));

  strokeWeight(10);
  drawBranch(leftend.x, leftend.y, 90, radians(-170));
  drawBranch(leftend.x, leftend.y, 90, radians(-110));
  drawBranch(rightend.x, rightend.y, 90, radians(-70));
  drawBranch(rightend.x, rightend.y, 90, radians(-10));

}


PVector drawBranch(float startX, float startY, float length, float angle)
{
  float endX = startX + cos(angle) * length;
  float endY = startY + sin(angle) * length;

  line(startX, startY, endX, endY);
  return new PVector(endX, endY);
}
