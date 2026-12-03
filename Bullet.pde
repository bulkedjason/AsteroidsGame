class Bullet extends Floater  
{
  public Bullet(Spaceship theShip){
    myCenterX=theShip.getX();
    myCenterY=theShip.getY();
    myXspeed =theShip.getYSpeed();
    myYspeed =theShip.getXSpeed();
    myPointDirection=theShip.getPoint();
  }
  public void show(){
    fill(255,255,0);
    ellipse((int)myCenterX,(int)myCenterY,20,20);
  }
   public void move ()   //move the floater in the current direction of travel
  {      
    //change the x and y coordinates by myXspeed and myYspeed       
    myCenterX += myXspeed;    
    myCenterY += myYspeed;     
  }
  public double getX(){
    return myCenterX;
  }
  public double getY(){
    return myCenterY;
  }
}
