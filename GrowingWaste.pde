Branch[] branches;
PVector[] bend;
PVector[] sbend;

void setup ()
{
  size(1400, 900);
  bend = new PVector[6];
  sbend = new PVector[12];
  branches = new Branch[30];
  // Left main branches
  branches[0] = new Branch(665, 680, 150, -150);
  branches[1] = new Branch(675, 580, 140, -145);
  branches[2] = new Branch(685, 500, 120, -135);

  // Right main branches
  branches[3] = new Branch(735, 680, 150, -30);
  branches[4] = new Branch(725, 580, 140, -35);
  branches[5] = new Branch(715, 500, 120, -45);



  for (int i=0; i<6; i++)
  {
    bend[i]=branches[i].drawBranch();
    float pangle = degrees(branches[i].angle);
    float angle1;
    float angle2;
    if (i < 3)
    {
      angle1 = max(-175, pangle - 15);
      angle2 = min(-95, pangle + 25);
    } else
    {
      angle1 = max(-85, pangle - 25);
      angle2 = min(-5, pangle + 15);
    }
    branches[6+i*2]=new Branch(bend[i].x, bend[i].y, 65, angle1);
    branches[7+i*2]=new Branch(bend[i].x, bend[i].y, 65, angle2);
  }
  for (int i = 0; i < 12; i++)
  {
    int bindex = 6 + i;

    sbend[i] = branches[bindex].drawBranch();

    float pangle = degrees(branches[bindex].angle);
    float angle3;

    if (i < 6)
    {
      angle3 = constrain(pangle + 15, -170, -95);
    } else
    {
      angle3= constrain(pangle - 15, -85, -10);
    }

    branches[18 + i] =
      new Branch(sbend[i].x, sbend[i].y, 45, angle3);
  }
}


void draw()
{

  background(#87CEEB);
  rectMode(CENTER);
  noStroke();
  fill(#6B8050);
  rect(700, 865, 500, 40);
  fill(#4D3210);
  beginShape();
  vertex(645, 900);
  vertex(755, 900);
  vertex(725, 470);
  vertex(680, 470);
  endShape(CLOSE);



  for (int i=0; i<branches.length; i++)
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
