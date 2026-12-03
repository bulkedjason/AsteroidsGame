Spaceship ship;
ArrayList <Bullet> bull=new ArrayList<Bullet>();
ArrayList<Asteroid> rocks;
boolean up = false;
boolean left = false;
boolean right = false;
Star[] sky=new Star[200];
public void setup() 
{
  ship=new Spaceship();
  size(500,500);
  for(int i=0;i<200;i++){
    sky[i]=new Star();
  }
  rocks=new ArrayList<Asteroid>();
  for (int i = 0; i < 10; i++) {
    rocks.add(new Asteroid());
  }
}
public void draw() 
{
  background(0);
  for (int i = 0; i < rocks.size(); i++) {
    double distance = dist(
      (float)ship.myCenterX,
      (float)ship.myCenterY,
      (float)rocks.get(i).getX(),
      (float)rocks.get(i).getY()
    );
  
    if (distance < 20) {
      rocks.remove(i);
      i--;
      rocks.add(new Asteroid());
    }
    else {
      rocks.get(i).move();
      rocks.get(i).show();
    }
  }
  for(int i=0;i<200;i++){
    sky[i].show();
  }
  if (up)
  {
    ship.accelerate(0.3);
  }
  if (left)
  {
    ship.turn(-3);
  }
  
  if (right)
  {
    ship.turn(3);
  }
  ship.move();
  ship.show();
  ship.slowDown();
  for(int i=0;i<bull.size();i++){
    bull.get(i).move();
    bull.get(i).accelerate(4);
    bull.get(i).show();
    for (int j = 0; j < rocks.size(); j++) {
       double distance = dist(
        (float)bull.get(i).getX(),
        (float)bull.get(i).getY(),
        (float)rocks.get(j).getX(),
        (float)rocks.get(j).getY()
       );
  
      if (distance < 20) {
        rocks.remove(j);
        bull.remove(i);
        rocks.add(new Asteroid());
        break;
      }
    }
  }
}
void keyPressed()
{
  if (keyCode == UP) up = true;
  if (keyCode == LEFT) left = true;
  if (keyCode == RIGHT) right = true;
  if(key==' '){
    bull.add(new Bullet(ship));
  }
  if (key == 'a')
  {
    ship.myXspeed = 0;
    ship.myYspeed = 0;

    ship.myCenterX = Math.random() * width;
    ship.myCenterY = Math.random() * height;

    ship.myPointDirection = Math.random() * 360;
  }
}

void keyReleased()
{
  if (keyCode == UP) up = false;
  if (keyCode == LEFT) left = false;
  if (keyCode == RIGHT) right = false;
}
