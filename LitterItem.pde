
class LitterItem
{
  float x;
  float y;
  float isize;
  float rotation;
  int category;

  LitterItem(float x, float y, int category)
  {
    this.x = x;
    this.y = y;
    this.category = category;

    isize = random(15, 24);
    rotation = random(-PI, PI);
  }

  void display()
  {
    pushMatrix();

    translate(x, y);
    rotate(rotation);

    noStroke();

    if (category == 0)
    {
      fill(23, 69, 232, 190);; // plastic
    } else if (category == 1)
    {
      fill(255, 210, 28, 190); // paper
    } else if (category == 2)
    {
      fill(255, 117, 24, 190); // metal
    } else if (category == 3)
    {
      fill(229, 27, 35, 190); //other
    } else if (category == 4)
    {
      
     fill(145, 70, 216, 190); //glass
    } else
    {
     fill(60, 219, 46, 190); // leaves
    }

    if (category == 0)
    {
      ellipse(0, 0, isize, isize); //plastic
    } else if (category == 1)
    {
      rectMode(CENTER);
      rect(0, 0, isize, isize); //paper
    } else if (category == 2)
    {
      triangle(0, -isize, -isize, isize, isize, isize); //metal
    } else if (category == 3)
    {
      drawStar(0, 0, isize * 0.45, isize, 5);
    } else if (category == 4)
    {
      quad(0, -isize, isize, 0, 0, isize, -isize, 0); //glass
    } else
    {
      drawLeaf();
    }

    popMatrix();
  }

  void drawStar(float x, float y, float innerRadius,
    float outerRadius, int points)
  {
    float angle = TWO_PI / points;
    float halfAngle = angle / 2;

    beginShape();

    for (int i = 0; i < points; i++)
    {
      float outerX = x + cos(i * angle - HALF_PI) * outerRadius;
      float outerY = y + sin(i * angle - HALF_PI) * outerRadius;

      vertex(outerX, outerY);

      float innerX = x + cos(i * angle + halfAngle - HALF_PI) * innerRadius;
      float innerY = y + sin(i * angle + halfAngle - HALF_PI) * innerRadius;

      vertex(innerX, innerY);
    }

    endShape(CLOSE);
  }


  void drawLeaf()
  {
    beginShape();

    vertex(0, -isize);

    bezierVertex(
      isize, -isize,
      isize, isize,
      0, isize
      );

    bezierVertex(
      -isize, isize,
      -isize, -isize,
      0, -isize
      );

    endShape(CLOSE);


    noStroke();
  }
}
