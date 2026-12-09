class ClockArm
{
  float angle;
  PImage arm;

  ClockArm() // Initialises Class
  {
    imageMode(CENTER);
    arm = loadImage("ClockArm.png");
  }

  void draw(int dataValue)
  {
    // Convert the 0-100 percentage from Data into radians (0 to 360 degrees)
    angle = map(dataValue, 0, 100, 0, TWO_PI);

    pushMatrix();
    translate(300, 300); // Move origin to center of the clock
    rotate(-angle);       // Rotate clockwise
    image(arm, 0, 0, (width-50), (height-100));
    popMatrix();
  }
}
