Clock clock;
Data data;

int currentIndex = 0;
int lastStepTime = 0;

void setup()
{
  size(600, 600);
  background(0);

  clock = new Clock();
  data = new Data();
  lastStepTime = millis();
}

void draw()
{
  // Advance to the next data point once every 1000ms (1 second)
  if (millis() - lastStepTime >= 1000)
  {
    currentIndex = (currentIndex + 1) % data.getDataLength();
    lastStepTime = millis();
  }

  int currentValue = data.getData(currentIndex);
  clock.draw(currentValue);
}
