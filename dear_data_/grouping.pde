void calculateFlowerPositions() {
  
  int flowerIndex = 0;

  for (int ringNumber = 0; ringNumber < ringCounts.length; ringNumber++) {
    int flowersInRing = ringCounts[ringNumber];
    float ringRadius = firstRingRadius + ringNumber * ringGap;
    for (int flowerNumber = 0; flowerNumber < flowersInRing; flowerNumber++) {

      float angle = TWO_PI * flowerNumber / flowersInRing + ringNumber * (PI / flowersInRing) - HALF_PI;
      float x = centreX + ringRadius * cos(angle);
      float y = centreY + ringRadius * sin(angle);
      Edit.get(flowerIndex).position.set(x, y);
      flowerIndex++;
    }
  }
}
void drawRings() {
  noFill();
  stroke(180);
  strokeWeight(0.51);
  
  int numberOfRings = ringCounts.length;

  for (int i = 0; i < numberOfRings; i++) {
    float radius = firstRingRadius + i * ringGap;
    ellipse(centreX, centreY, radius * 2, radius * 2);
  }
}
