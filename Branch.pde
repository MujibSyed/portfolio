class Branch
{
  float startX;
  float startY;
  float length;
  float angle;

  Branch(float x, float y, float length, float angle)
  {
    startX = x;
    startY = y;
    this.length = length;
    this.angle = radians(angle);
  }
  PVector drawBranch()
  {
    float endX = startX + cos(angle) * length;
    float endY = startY + sin(angle) * length;

    stroke(#4D3210);
    strokeWeight(map(length,65,160,4,10));
    line(startX, startY, endX, endY);
    return new PVector(endX, endY);
  }
}
