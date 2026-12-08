Branch[] branches;
PVector[] bend;
PVector[] sbend;
LitterItem[] litteritem;
boolean keyOpen= false;

void setup ()
{
  size(1400, 900);
  bend = new PVector[6];
  sbend = new PVector[12];
  branches = new Branch[30];
  // left main branches
  branches[0] = new Branch(665, 680, 165, -150);
  branches[1] = new Branch(675, 580, 150, -145);
  branches[2] = new Branch(685, 500, 120, -135);
 
  

  // right main branches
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
  branches[18] = new Branch(690, 470, 155, -125);
  branches[19] = new Branch(700, 470, 175, -90);
  branches[20] = new Branch(710, 470, 155, -55);

  PVector topLeft = branches[18].drawBranch();
  PVector topCentre = branches[19].drawBranch();
  PVector topRight = branches[20].drawBranch();
  
  branches[21] = new Branch(topLeft.x, topLeft.y, 75, -165);
  branches[22] = new Branch(topLeft.x, topLeft.y, 75, -105);
  branches[23] = new Branch(topCentre.x, topCentre.y, 65, -125);
  branches[24] = new Branch(topCentre.x, topCentre.y, 65, -55);
  branches[25] = new Branch(topRight.x, topRight.y, 75, -75);
  branches[26] = new Branch(topRight.x, topRight.y, 75, -15);

 


  drawLitter();
}


void draw()
{

  background(#F1F0EB);
  rectMode(CENTER);
  noStroke();
  fill(#5A3A1B);
  beginShape();
  vertex(655, 900);
  vertex(745, 900);
  vertex(720, 470);
  vertex(680, 470);
  endShape(CLOSE);
  fill(#6B8050);
  rect(700, 885, 500, 40);





  for (int i=0; i<branches.length; i++)
  {
    branches[i].drawBranch();
  }

  for (int i = 0; i < litteritem.length; i++)
  {
    litteritem[i].display();
  }
  drawKey();
}

void drawLitter()
{
  Table data = loadTable("Growing waste - Sheet1.csv", "header");
  int[] count= new int[6];
  for (TableRow row : data.rows())
  {
    count[0] += row.getInt("Plastic");
    count[1] += row.getInt("Paper");
    count[2] += row.getInt("Metal");
    count[3] += row.getInt("Other");
    count[4] += row.getInt("Glass");
    count[5] += row.getInt("Litter free");
  }
  int total =0;
  for (int i=0; i<count.length; i++)
  {
    total += count[i];
  }
  litteritem = new LitterItem[total];
  int itemindex=0;
  randomSeed(10);
  for (int category=0; category<count.length; category++)
  {
    for (int j=0; j<count[category]; j++)
    {
      int brIndex=int(random(branches.length));
      float distance=random(0.15, 1.0);
      float itemX = branches[brIndex].startX +
        cos(branches[brIndex].angle) *
        branches[brIndex].length * distance;

      float itemY = branches[brIndex].startY +
        sin(branches[brIndex].angle) *
        branches[brIndex].length * distance;

      float spread = random(-3.5, 3.5);
      itemX += random(-12, 12)*spread;
      itemY += random(-12, 12)*spread;

      litteritem[itemindex] =
        new LitterItem(itemX, itemY, category);

      itemindex++;
    }
  }

  println("Total observations: " + itemindex);
}

void mousePressed()
{
  if (mouseX >= 25 && mouseX <= 150 &&
    mouseY >= 25 && mouseY <= 67)
  {
    keyOpen = !keyOpen;
  }
}

void drawKey()
{
  pushStyle();
  rectMode(CORNER);
  noStroke();
  fill(25, 25, 25, 220);
  rect(25, 25, 125, 42, 8);

  fill(255);
  textAlign(LEFT, CENTER);
  textSize(16);

  if (keyOpen)
  {
    text("-  LITTER KEY", 42, 46);
  } else
  {
    text("+  LITTER KEY", 42, 46);
  }


  if (keyOpen)
  {
    fill(245, 244, 238, 240);
    stroke(40, 40, 40, 200);
    strokeWeight(2);
    rect(25, 75, 220, 240, 10);
    textAlign(LEFT, CENTER);
    textSize(15);
    fill(#222222);

    //plastic
    fill(23, 69, 232, 190);
    ellipse(55, 105, 17, 17);
    fill(#222222);
    text("Plastic", 85, 105);

    // paper
    fill(255, 210, 28, 190);
    rectMode(CENTER);
    rect(55, 140, 17, 17);
    fill(#222222);
    text("Paper", 85, 140);

    // metal
    fill(255, 117, 24, 190);
    triangle(55, 165, 45, 183, 65, 183);
    fill(#222222);
    text("Metal", 85, 175);

    // Other
    fill(229, 27, 35, 190);
    drawKeyStar(55, 210, 11, 5);
    fill(#222222);
    text("Other", 85, 210);

    // Glass
    fill(145, 70, 216, 190);
    quad(55, 235, 65, 245, 55, 255, 45, 245);
    fill(#222222);
    text("Glass", 85, 245);

    // Litter free
    fill(60, 219, 46, 190);
    ellipse(55, 280, 13, 20);
    stroke(#245C29);
    strokeWeight(1);
    fill(#222222);
    text("Litter free", 85, 280);
  }

  popStyle();
}

void drawKeyStar(float x, float y, float outerRadius, float innerRadius)
{
  beginShape();
  for (int i = 0; i < 10; i++)
  {
    float angle = TWO_PI * i / 10 - HALF_PI;
    float radius;
    if (i % 2 == 0)
    {
      radius = outerRadius;
    } else
    {
      radius = innerRadius;
    }
    float sx = x + cos(angle) * radius;
    float sy = y + sin(angle) * radius;
    vertex(sx, sy);
  }
  endShape(CLOSE);
}
