 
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

    isize = random(9, 16);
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
      fill(#3685D8); // plastic
    }
    else if (category == 1)
    {
      fill(#E8C66A); // paper
    }
    else if (category == 2)
    {
      fill(#858585); // metal
    }
    else if (category == 3)
    {
      fill(#65D5D5); //glass
    }
    else if (category == 4)
    {
      fill(#3CDB2E); // leaves
    }
    else
    {
      fill(#A77BE8); //other
    }

    if (category == 0)
    {
      ellipse(0, 0, isize, isize); //plastic
    }
    else if (category == 1)
    {
      rectMode(CENTER);
      rect(0, 0, isize, isize); //paper
    }
    else if (category == 2)
    {
      triangle(0, -isize, -isize, isize, isize, isize); //metal
    }
    else if (category == 3)
    {
      quad(0, -isize, isize, 0, 0, isize, -isize, 0); //glass
    }
    else if (category == 4)
    {
      fill(#3CDB2E);
      drawLeaf(); 
    }
    else
    {
      drawStar(0, 0, isize * 0.45, isize, 5);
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
