import controlP5.*;
//import java.util.ArayList;
ControlP5 cp5;

/*====== UI variables ======*/
int currentPart = 1;

/*====== Colors for collision results ======*/
// You may change these to something else, whether due to difficulty
// seeing green/red, or just personal preference!
color noCollide = color(255, 0, 0);
color collide = color(0, 255, 0);

/*====== Box storage for part 4 ======*/
ArrayList<Box> boxes = new ArrayList<Box>();

/* TODO(s):
Create a Box class
Create a class for holding data for a moving object
*/
int weightVal = 3;
void setup()
{
  size(1200, 800, P2D);

  /*====== UI SETUP ======*/
  cp5 = new ControlP5(this);
  // TODO: Add controls
  cp5.addSlider("sliderRadius")
     .setCaptionLabel("Radius")
     .setRange(10,80)
     .setPosition(40,50)
     .setWidth(100);
  cp5.addSlider("sliderMovementSpeed")
     .setCaptionLabel("Movement Speed")
     .setRange(1,30)
     .setPosition(40,70)
     .setWidth(100);
  cp5.addButton("buttonPrevious")
     .setPosition(40, 20)
     .setLabel("PREV");
  cp5.addButton("buttonNext")
     .setPosition(120, 20)
     .setLabel("NEXT");
  cp5.addToggle("toggleDebug")
     .setPosition(200, 20)
     .setLabel("DEBUG");
     
  /*====== CREATE BOXES FOR PART 4 ======*/
  boxes.add(new Box(200, 150, 100, 150));
  boxes.add(new Box(400, 150, 100, 350));
  boxes.add(new Box(425, 50, 300, 50));
  for (int i = 0; i < 3; i++)
    for (int j = 0; j < 3; j++)
      boxes.add(new Box(600+i*150, 300+j*150, 80, 80));

  // Borders of the window, boxes are just off screen.
  boxes.add(new Box(-10, -10, width+10, 10));
  boxes.add(new Box(-10, 0, 10, height));
  boxes.add(new Box(0, height, width, height+10));
  boxes.add(new Box(width, 0, width+10, height));
  
  strokeWeight(weightVal); // Make lines easier to see
}

boolean CircleToLine(PVector lineStart, PVector lineEnd, PVector circleCenter, int circleRadius)
{
  PVector lineVec = new PVector(lineEnd.x - lineStart.x, lineEnd.y - lineStart.y);
  float lineMag = lineVec.mag();
  lineVec.normalize();
  
  PVector lineToCircle = new PVector(circleCenter.x - lineStart.x, circleCenter.y - lineStart.y);
  float dotProd = lineVec.dot(lineToCircle);
  
  lineVec.mult(dotProd);
  
  PVector projPointRasterVec = new PVector(lineVec.x + lineStart.x, lineVec.y + lineStart.y);
  
  if(dotProd > 0 && lineVec.mag() > lineMag)
  {
    projPointRasterVec = new PVector(lineEnd.x, lineEnd.y);
  }
  else if(dotProd < 0)
  {
    projPointRasterVec = new PVector(lineStart.x, lineStart.y);
  }
  
  
  
  if(cp5.getController("toggleDebug").getValue() == 1)
  {
    line((int)lineStart.x, (int)lineStart.y, (int)lineToCircle.x + lineStart.x, (int)lineToCircle.y + lineStart.y);
    line(circleCenter.x, circleCenter.y, projPointRasterVec.x, projPointRasterVec.y);
    circle(projPointRasterVec.x, projPointRasterVec.y, 10);
  }
  
  //Calculate if projected dot is within circle and inside lineSegment
  PVector seperation = new PVector(circleCenter.x - projPointRasterVec.x, circleCenter.y - projPointRasterVec.y);
  float startDist = new PVector(projPointRasterVec.x - lineStart.x, projPointRasterVec.y - lineStart.y).mag();
  float endDist = new PVector(projPointRasterVec.x - lineEnd.x, projPointRasterVec.y - lineEnd.y).mag();

  if(seperation.mag() <= circleRadius && startDist + endDist <= lineMag + circleRadius)
  {
    return true;
  }
  else
  {
    return false;
  }
  
  
}


void PartOne()
{
  
  int radius = (int)cp5.getController("sliderRadius").getValue();
  /*====== PROVIDED LINE DATA - DON'T CHANGE THESE VALUES! ======*/
  PVector p1 = new PVector(100, 500);
  PVector p2 = new PVector(800, 200);
  line(p1.x, p1.y, p2.x, p2.y);
  circle(p1.x, p1.y, 10);
  circle(p2.x, p2.y, 10);

  circle(mouseX, mouseY, radius*2);
  boolean collidedWithLine = false;
  // TODO: Implement Circle-To-Line collision
  // A function would be best, so you can reuse it later!
  // Be sure to change to the boolean if a collision is detected.
  collidedWithLine = CircleToLine(p1, p2, new PVector(mouseX, mouseY), radius);

  if (collidedWithLine)
    fill(collide);
  else
    fill(noCollide);
}

void PartTwo()
{
  int radius = (int)cp5.getController("sliderRadius").getValue();
  /*====== PROVIDED DATA - DON'T CHANGE THESE VALUES! ======*/
  // A rectangle defined by a point, plus a width and height
  PVector topLeft = new PVector(100, 300);
  float rWidth = 150;
  float rHeight = 100;

  // A series of points for the polygon shape
  ArrayList<PVector> points = new ArrayList<PVector>();
  points.add(new PVector(400, 200));
  points.add(new PVector(600, 200));
  points.add(new PVector(550, 300));
  points.add(new PVector(650, 400));
  points.add(new PVector(550, 450));
  points.add(new PVector(600, 600));
  points.add(new PVector(400, 600));
  points.add(new PVector(450, 400));

  // Draw polygon
  beginShape();
  for (int i = 0; i < points.size(); i++)
    vertex(points.get(i).x, points.get(i).y);
  endShape();

  // Draw the rectangle
  rect(topLeft.x, topLeft.y, rWidth, rHeight);
  strokeWeight(weightVal); // Make lines easier to see
  /*====== PROVIDED DATA -- DON'T CHANGE THESE VALUES! ======*/
  Box box = new Box(topLeft.x, topLeft.y, rWidth, rHeight);
  // TODO: Implement 4 line-to-circle collision tests for the 4 edges of the box
  //boolean CircleToLine(PVector lineStart, PVector lineEnd, PVector circleCenter, int circleRadius)
  boolean boolCollide = false;
  
  //Box Collision Check
  for(Line line : box.getLines())
  {
    if (CircleToLine(line.startPos, line.endPos, new PVector(mouseX, mouseY), radius))
    {
      boolCollide = true;
    }  
  }
  
  //Poligon Collision Check
  int i = 0;
  while(i < points.size())
  {
    Line currentLine;
    if(i + 1 == points.size())
    {
      currentLine = new Line(points.get(i).x, points.get(i).y, points.get(0).x, points.get(0).y);
    }
    else
    {
      currentLine = new Line(points.get(i).x, points.get(i).y, points.get(i + 1).x, points.get(i + 1).y);
    }
    if(CircleToLine(currentLine.startPos, currentLine.endPos, new PVector(mouseX, mouseY), radius))
    {
      boolCollide = true;
    }
    i++;
  }
  
  
  
  if(boolCollide)
  {
    fill(collide);
  }
  else
  {
    fill(noCollide);
  }
  
  
  // TODO: Implement a line-to-circle collision tests for each pair of adjacent points
  // from the points ArrayList.
  // For each collision test, draw a color-coded line based on results
  

  strokeWeight(1);
  stroke(0);
  circle(mouseX, mouseY, radius*2);
}


void PartThree()
{
  Box b = new Box(200, 250, 400, 300);
  //Draw Circle
  float radius = cp5.getController("sliderRadius").getValue();
  PVector circlePos = new PVector(mouseX, mouseY);
  b.Draw();
  circlePos = b.BoxToCircle(circlePos, radius).updatedPos;
  circle(circlePos.x, circlePos.y, radius * 2);
  
  
}
PVector movementHeading = new PVector(0,0);
PVector circlePos = new PVector(50, 500);
void PartFour()
{
  float radius = cp5.getController("sliderRadius").getValue();
  float movementSpeed = cp5.getController("sliderMovementSpeed").getValue();
  

  
  // TODO: Draw the boxes from the ArrayList
  strokeWeight(weightVal);
  for(Box b : boxes)
  {
    b.Draw();
    CollisionObj collision = b.BoxToCircle(circlePos, radius);
    if(collision.collisionDetected)
    {
      PVector toCenter = collision.toObj;
      circlePos = collision.updatedPos;
      if(abs(toCenter.x) > abs(toCenter.y))
      {
        movementHeading = new PVector(movementHeading.x * -1, movementHeading.y);
      }
      else if(abs(toCenter.x) < abs(toCenter.y))
      {
        movementHeading = new PVector(movementHeading.x, movementHeading.y * -1);
      }
      else
      {
        movementHeading = new PVector(movementHeading.x * -1, movementHeading.y * -1);
      }
    }
  }
  // TODO: Implement box-to-circle collision against all boxes in the ArrayList object.
  // If there is a collision, "bounce" the moving object by inversting the appropriate
  // component of its direction vector
  movementHeading.normalize();
  movementHeading.mult(movementSpeed);
  circlePos.x = circlePos.x + movementHeading.x;
  circlePos.y = circlePos.y + movementHeading.y;
  movementHeading.normalize();
  circle(circlePos.x, circlePos.y, radius * 2);
  stroke(255);
  // TODO: Draw a line from the object to the mouse (for aiming the object's direction vector)
  line(mouseX, mouseY, circlePos.x, circlePos.y);
  stroke(0);

  return;
}

void draw()
{
  background(100);
  
  if (currentPart == 1)
    PartOne();
  if (currentPart == 2)
    PartTwo();
  if (currentPart == 3)
    PartThree();
  if (currentPart == 4)
    PartFour();
}

void mouseClicked()
{
  // Ignore mouse clicks over controls
  if (cp5.isMouseOver())
    return;
    
  if (currentPart == 4)
  {
    // TODO: Get a direction vector from the object's center to the mouse
    // Normalize and set the object's direction vector with it
    movementHeading = new PVector(mouseX - circlePos.x, mouseY - circlePos.y);
  }
}

void Next()
{
  currentPart++;
  if (currentPart > 4)
    currentPart = 1;
}

void Prev()
{
  currentPart--;
  if (currentPart < 1)
    currentPart = 4;
}

public void buttonNext()
{
  Next();
}

public void buttonPrevious()
{
  Prev();
}

class Line{
 public PVector startPos;
 public PVector endPos;
 Line(PVector startPos, PVector endPos)
 {
   this.startPos = startPos;
   this.endPos = endPos;
 }
 Line(float startX, float startY, float endX, float endY)
 {
   startPos = new PVector(startX, startY);
   endPos = new PVector(endX, endY);
 }
}
class CollisionObj{
 public PVector updatedPos;
 public boolean collisionDetected;
 public PVector toObj;
 CollisionObj(PVector updatedPos, boolean collisionDetected, PVector toObj)
 {
   this.updatedPos = updatedPos;
   this.collisionDetected = collisionDetected;
   this.toObj = toObj;
 }
}

class Box{
  public float top, left, boxWidth, boxHeight;
  
  public Line lineTop, lineRight, lineLeft, lineBottom;
  
 Box(float left, float top, float boxWidth, float boxHeight)
 {
   this.top = top;
   this.left = left;
   this.boxWidth = boxWidth;
   this.boxHeight = boxHeight;
   
   lineTop = new Line(left, top, left + boxWidth, top);
   lineLeft = new Line(left, top, left, top + boxHeight);
   lineBottom = new Line(left, top + boxHeight, left + boxWidth, top + boxHeight);
   lineRight = new Line(left + boxWidth, top, left + boxWidth, top + boxHeight);
 }
 
 //Returns the updated circlePos, accounting for collision
 CollisionObj BoxToCircle(PVector circlePos, float radius)
 {
   float closestPointX = max(left, min(left+boxWidth, circlePos.x));
   float closestPointY = max(top, min(top+boxHeight, circlePos.y));
   
   PVector toCenter = new PVector(circlePos.x - closestPointX, circlePos.y - closestPointY);
   boolean debug = cp5.getController("toggleDebug").getValue() == 1;
   if(debug)
   {
      noFill();
      circle(circlePos.x, circlePos.y, radius * 2);
      fill(noCollide);
      circle(closestPointX, closestPointY, 10);
      line(closestPointX, closestPointY, closestPointX + toCenter.x, closestPointY + toCenter.y);
   }
   
   
   if(toCenter.mag() < radius)
   {
     float overlap = radius - toCenter.mag();
     PVector toCircle = toCenter.copy();
     toCenter.normalize();
     toCenter.mult(overlap);
     //fill(collide);
     return new CollisionObj(new PVector(circlePos.x + toCenter.x, circlePos.y + toCenter.y), true, toCircle);
   }
   else
   {
     fill(noCollide);
     return new CollisionObj(circlePos, false, toCenter);
   }
 }
 
 ArrayList<Line> getLines()
 {
   ArrayList<Line> list = new ArrayList();
   list.add(lineTop);
   list.add(lineLeft);
   list.add(lineRight);
   list.add(lineBottom);
   return list;
 }

 
 void Draw()
 {  
   shapeMode(CORNERS);
   rect(left, top, boxWidth, boxHeight);

 }


}
