class ClockArm
{
  //int time;
  //float angle;
  
  PImage arm;

  ClockArm() // Initialises Class
  {
    imageMode(CENTER);
    arm = loadImage("ClockArm.png");
  }



  void draw()
  {
    image(arm, 300, 300, width, height);
    //rect(300,300,50,10);
  }
}
