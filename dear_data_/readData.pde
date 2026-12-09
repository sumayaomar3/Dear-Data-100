void readData() {
   
  String [] lines = loadStrings("observations.csv");
  int counter=0;
   
  for (String line : lines) {
    String [] tokens = split(line,",");
    int   editnum = int(trim(tokens[0]));
    String  editst   = (tokens[1]);
    String  sub  = (tokens[2]);
    String   music  = (tokens[3]);

    if (counter>0) {
      Edits flow = new Edits (editnum, editst, sub, music);
      Edit.add(flow);
    }
    counter ++;
  }
}
