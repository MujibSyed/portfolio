Branch[] branches;
PVector[] bend;
PVector[] sbend;
LitterItem[] litteritem;
boolean keyOpen= false;
int selected=-1;
boolean[] multisel  = new boolean[6];
int[][] weekly=new int[6][9];
String[] catnames = {
  "Plastic", "Paper", "Metal",
  "Other", "Glass", "Litter free"
};



void setup ()
{
  size(1400, 900);
  bend = new PVector[6];
  sbend = new PVector[12];
  branches = new Branch[30];

  branches[0] = new Branch(665, 680, 165, -150);
  branches[1] = new Branch(675, 580, 150, -145);
  branches[2] = new Branch(685, 500, 120, -135);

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
  fill(25, 25, 25, 220);
  textAlign(CENTER, CENTER);
  textSize(42);
  text("Growing Waste", 700, 65);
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
  lineGraph();
}



void drawLitter()
{
  Table data = loadTable("Growing waste - Sheet1.csv", "header");
  int[] count= new int[6];
  for (int w = 0; w < data.getRowCount() && w < 9; w++)
  {
    TableRow row = data.getRow(w);

    weekly[0][w] = row.getInt("Plastic");
    weekly[1][w] = row.getInt("Paper");
    weekly[2][w] = row.getInt("Metal");
    weekly[3][w] = row.getInt("Other");
    weekly[4][w] = row.getInt("Glass");
    weekly[5][w] = row.getInt("Litter free");

    for (int c = 0; c < 6; c++)
    {
      count[c] += weekly[c][w];
    }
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

  println(itemindex);
}



void mousePressed()
{
  if (mouseX >= 25 && mouseX <= 150 &&
    mouseY >= 25 && mouseY <= 67)
  {
    keyOpen = !keyOpen;
  }
  for (int i = litteritem.length - 1; i >= 0; i--)
  {
    if (dist(mouseX, mouseY,
      litteritem[i].x, litteritem[i].y) < litteritem[i].isize)
    {
      int category = litteritem[i].category;
      multisel[category] = !multisel[category];
      return;
    }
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



void lineGraph()
{
  boolean anythingSelected = false;

  for (int c = 0; c < 6; c++)
  {
    if (multisel[c])
    {
      anythingSelected = true;
    }
  }

  if (!anythingSelected)
  {
    return;
  }

  pushStyle();

  rectMode(CORNER);
  noStroke();
  fill(25, 25, 25, 235);
  rect(1010, 490, 365, 350, 12);

  fill(255);
  textAlign(LEFT, CENTER);
  textSize(21);
  text("Category comparison", 1035, 525);

  textSize(13);
  fill(200);
  text("Weekly observations", 1035, 555);

  float graphLeft = 1060;
  float graphRight = 1340;
  float graphTop = 590;
  float graphBottom = 735;
  int highest = 20;
  stroke(120);
  strokeWeight(1);
  line(graphLeft, graphTop, graphLeft, graphBottom);
  line(graphLeft, graphBottom, graphRight, graphBottom);

  for (int i = 0; i <= 4; i++)
  {
    float y = map(i, 0, 4, graphBottom, graphTop);
    int value = i * 5;

    stroke(100, 100, 100, 130);
    line(graphLeft, y, graphRight, y);

    noStroke();
    fill(210);
    textAlign(RIGHT, CENTER);
    text(value, graphLeft - 10, y);
  }

  for (int c = 0; c < 6; c++)
  {
    if (multisel[c])
    {
      strokeWeight(3);
      stroke(Col(c));
      noFill();
      beginShape();

      for (int w = 0; w < 9; w++)
      {
        float x = map(w, 0, 8, graphLeft, graphRight);
        float y = map(weekly[c][w],
          0, highest, graphBottom, graphTop);
        vertex(x, y);
      }
      endShape();
      for (int w = 0; w < 9; w++)
      {
        float x = map(w, 0, 8, graphLeft, graphRight);
        float y = map(weekly[c][w],
          0, highest, graphBottom, graphTop);

        fill(Col(c));
        stroke(255);
        strokeWeight(1);
        ellipse(x, y, 7, 7);
      }
    }
  }

  fill(220);
  noStroke();
  textAlign(CENTER, TOP);
  textSize(10);

  for (int w = 0; w < 9; w++)
  {
    float x = map(w, 0, 8, graphLeft, graphRight);
    text("W" + (w + 1), x, graphBottom + 5);
  }


  textAlign(LEFT, CENTER);
  textSize(11);

  for (int c = 0; c < 6; c++)
  {
    if (multisel[c])
    {
      int column = c % 2;
      int row = c / 2;
      float lx = 1040 + column * 165;
      float ly = 775 + row * 18;
      fill(Col(c));
      noStroke();
      ellipse(lx, ly, 9, 9);
      fill(230);
      text(catnames[c], lx + 12, ly);
    }
  }
  popStyle();
}
color Col(int c)
{
  if (c == 0) return color(23, 69, 232);
  if (c == 1) return color(255, 210, 28);
  if (c == 2) return color(255, 117, 24);
  if (c == 3) return color(229, 27, 35);
  if (c == 4) return color(145, 70, 216);
  return color(60, 219, 46);
}
