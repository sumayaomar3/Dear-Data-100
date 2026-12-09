void mousePressed() {
  effectsActive = !effectsActive;
  spinning = !spinning;
};
void keyPressed(){
  if (key == 'r' || key == 'R') {
    wholeSpinning = !wholeSpinning;
}
if (key == 'b' || key == 'B') activeGenre = activeGenre.equals("R&B") ? "" : "R&B";
if (key == 'f' || key == 'F') activeGenre = activeGenre.equals("Folk") ? "" : "Folk";
if (key == 'l' || key == 'L') activeGenre = activeGenre.equals("Latin&Urbano") ? "" : "Latin&Urbano";
if (key == 'k' || key == 'K') activeGenre = activeGenre.equals("Rock") ? "" : "Rock";
if (key == 'h' || key == 'H') activeGenre = activeGenre.equals("Hip-hop") ? "" : "Hip-hop";
if (key == 'p' || key == 'P') activeGenre = activeGenre.equals("Pop") ? "" : "Pop";
if (key == 'e' || key == 'E') activeGenre = activeGenre.equals("EDM") ? "" : "EDM";

for (Edits flower : Edit) {
  if (flower.musicGenre.equals(activeGenre)) {
    flower.flowerColour = color(255, 100, 180);
  } else {
    flower.flowerColour = flower.subjectColour();
  }
}
}
