Branch[] branches;
PVector[] bend;
PVector[] sbend;
LitterItem[] litteritem;

void setup ()
{
  size(1400, 900);
  bend = new PVector[6];
  sbend = new PVector[12];
  branches = new Branch[30];
  // Left main branches
  branches[0] = new Branch(665, 680, 165, -150);
  branches[1] = new Branch(675, 580, 150, -145);
  branches[2] = new Branch(685, 500, 120, -135);

  // Right main branches
  branches[3] = new Branch(735, 680, 165, -30);
  branches[4] = new Branch(725, 580, 150, -35);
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
    branches[6+i*2]=new Branch(bend[i].x, bend[i].y, 75, angle1);
    branches[7+i*2]=new Branch(bend[i].x, bend[i].y, 75, angle2);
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
      new Branch(sbend[i].x, sbend[i].y, 55, angle3);

    
  }
   drawLitter();
}


void draw()
{

  background(#87CEEB);
  rectMode(CENTER);
  noStroke();
  fill(#6B8050);
  rect(700, 885, 500, 40);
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

  for (int i = 0; i < litteritem.length; i++)
  {
    litteritem[i].display();
  }
}

void drawLitter()
{
  litteritem = new LitterItem[102];
  int itemindex = 0;
  randomSeed(10);
  for (int i = 0; i < branches.length; i++)
  {
    int num;
    if (i < 6)
    {
      num = 5;
    } else
    {
      num = 3;
    }
    for (int z = 0; z < num; z++)
    {
      float distance = random(0.55, 1.05);
      float itemX = branches[i].startX +
        cos(branches[i].angle) * branches[i].length * distance;
      float itemY = branches[i].startY +
        sin(branches[i].angle) * branches[i].length * distance;
      itemX += random(-12, 12);
      itemY += random(-12, 12);

      int category = int(random(6));
      litteritem[itemindex] =     new LitterItem(itemX, itemY, category);
      itemindex++;
    }
  }
  println(itemindex);
}
