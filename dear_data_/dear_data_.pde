import processing.sound.*; 
ArrayList<Edits> Edit = new ArrayList<Edits>();
int[] ringCounts = {5, 7, 9, 11, 13, 15, 17, 23};
float centreX;
float centreY;
float ringGap = 40;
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
boolean animationsActive = false;
String activeGenre = "";

void setup(){
  size(1500,900);
  centreX = width / 2;
  centreY = height / 2;
  readData();
  calculateFlowerPositions();

}
 void draw(){
   
  background(255,251,246);
  translate(centreX, centreY);
  rotate(wholeRotation);
  translate(-centreX, -centreY);
  drawRings();
  for (int i = 0; i < 100 && i < Edit.size(); i++) {
    Edit.get(i).display();
}
  
  if (spinning) {
    wheelRotation += wheelSpeed;
    calculateFlowerPositions();
}
  if (wholeSpinning) {
    wholeRotation += 0.02;
}
 resetMatrix();
  drawLegend();
  
 }
 void drawLegend() {
  textSize(30);
  textAlign(LEFT, CENTER);

  fill(#FFB2E9);
  ellipse(30, 30, 12, 12);
  fill(0);
  textSize(30);
  text("Singer", 42, 30);

  fill(#FFEDA5);
  ellipse(140, 30, 12, 12);
  fill(0);
  text("Anime", 152, 30);

  fill(#FFA5A8);
  ellipse(245, 30, 12, 12);
  fill(0);
  text("Show", 257, 30);

  fill(#CCA5FF);
  ellipse(30, 55, 12, 12);
  fill(0);
  text("Kpop idol", 42, 55);

  fill(#A5F5FF);
  ellipse(180, 55, 12, 12);
  fill(0);
  text("Gaming", 192, 55);

}
