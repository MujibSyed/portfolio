Branch[] branches;
void setup ()
{
  size(1200, 800);
  branches = new Branch[4];
  branches[0] = new Branch(600, 650, 150, -140);
  branches[1] = new Branch(600, 650, 150, -40);
  branches[2] = new Branch(600, 580, 120, -155);
  branches[3] = new Branch(600, 580, 120, -25);
  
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
  for(int i=0;i<branches.length;i++)
  {
    branches[i].drawBranch();
  }
}

   // PVector drawBranch(float startX, float startY, float length, float angle)
  //{
   // float endX = startX + cos(angle) * length;
    //float endY = startY + sin(angle) * length;

    //line(startX, startY, endX, endY);
    //return new PVector(endX, endY);
  //}
