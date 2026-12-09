
class Edits {

  int editNumber;
  String editingStyle;
  String subject;
  String musicGenre;
  PVector position;
  color flowerColour;

  // Constructor
  Edits(int editNumber, String editingStyle, String subject, String musicGenre) {

    this.editNumber = editNumber;
    this.editingStyle = editingStyle;
    this.subject = subject;
    this.musicGenre = musicGenre;
    position = new PVector(0, 0);
    flowerColour = subjectColour();
  }


  void display() {
    pushMatrix();
    translate(position.x, position.y);
    scale(0.6);
    if (effectsActive) {
      if (editingStyle.equals("Velocity")) {
        rotate(sin(frameCount * 0.015) * 0.5);
      } else if (editingStyle.equals("Transition")) {
        flipAngle = sin(frameCount * 0.04) * HALF_PI;
        scale(cos(flipAngle), 1);
      } else if (editingStyle.equals("Jugg")) {
        translate(random(-3, 3), random(-3, 3));
      } else if (editingStyle.equals("Mixed Media")) {
        //blank
      } else if (editingStyle.equals("Candy Style")) {
        float bounce = abs(sin(frameCount * 0.08)) * 8;
        translate(0, -bounce);
  }
}
    for (int i = 0; i < 5; i++) {
      
      pushMatrix();
      rotate(TWO_PI * i / 5);
      rectMode(CENTER);
      fill(flowerColour);
      stroke(40);
      rectMode(CENTER);
      rect(0, -30, 18, 35);
      int dots = editNumber / 5;
      if (i < editNumber % 5) {
        dots++;
      }

      fill(0);
      noStroke();
      for (int j = 0; j < dots; j++) {

        float dotX = (j % 3 - 1) * 4.5;
        float dotY = -44 + (j / 3) * 4.5;

        ellipse(dotX, dotY, 2.4, 2.4);
      }
      popMatrix();
}
    fill(245, 220, 160);
    ellipse(0, 0, 25, 25);
    fill(30);
    textAlign(CENTER, CENTER);
    textSize(17);
    text(editNumber, 0, 0);
    popMatrix();
  }
     color subjectColour(){
       if (subject.equals("Gaming")) {
         return color(#A5F5FF);
       } else if (subject.equals("Show")) {
         return color(#FFA5A8);
       } else if (subject.equals("Singer")) {
         return color(#FFB2E9);
       } else if (subject.equals("Anime")) {
         return color(#FFEDA5);
       } else if (subject.equals("Kpop Idol")) {
         return color(#CCA5FF);
       } else {return color(#D3FFA5);}
     }

}
