import processing.sound.*; 
ArrayList<Edits> Edit = new ArrayList<Edits>();
String []      soundFiles = {};
SoundFile []   genre = new SoundFile [10];
float centreX;
float centreY;
float ringGap = 30;
float firstRingRadius = 60;
boolean effectsActive = false;
boolean spinning = false;
float wheelRotation = 0;
float wheelSpeed = 0.03;
float flipAngle = 0;
float shakeAmount = 0;
float skewAmount = 0;
boolean wholeSpinning = false;
float wholeRotation = 0;

void setup(){
  size(1500,900);
  centreX = width / 2;
  centreY = height / 2;
  readData();
  calculateFlowerPositions();
};
 void draw(){
   
  background(255,251,246);
  translate(centreX, centreY);
  rotate(wholeRotation);
  translate(-centreX, -centreY);
  drawRings();
  
  for (Edits flower : Edit) {
    flower.display();
  }
  
  if (spinning) {
  wheelRotation += wheelSpeed;
  calculateFlowerPositions();
}
  if (wholeSpinning) {
  wholeRotation += 0.02;
}


 }
