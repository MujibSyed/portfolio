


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
  
  Branch leftBranch = new Branch(600, 600, 150, -140);
  Branch rightBranch = new Branch(600, 600, 150, -40);
  leftBranch.drawBranch();
  rightBranch.drawBranch();
}

   // PVector drawBranch(float startX, float startY, float length, float angle)
  //{
   // float endX = startX + cos(angle) * length;
    //float endY = startY + sin(angle) * length;

    //line(startX, startY, endX, endY);
    //return new PVector(endX, endY);
  //}
