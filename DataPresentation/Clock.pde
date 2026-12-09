class Clock
{
  PImage clockFace;
  ClockArm arm;

  Clock() // Initialises Class
  {
    imageMode(CENTER);
    clockFace = loadImage("ClockFace.png");

    arm = new ClockArm();
  }

  void draw(int dataValue)
  {
    image(clockFace, 300, 300, width, height);
    arm.draw(dataValue);
    fill(0);
    circle(300, 300, 10);
  }
}
