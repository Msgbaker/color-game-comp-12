void button() {
  tact=red;
  tactile(300, 500, 450, 515);
  fill(tact);
  text("START", 395, 500);
  //rect(300,450,200,65);
}

void menu() {
  //gif
  f++;
  image(gif[f], 0, 0, width, height);
  if (f==3) f=0;
  //title
  textSize(35);
  fill(red);
  textFont(font, 60);
  text("Color Matcher", 400, 280);
}


void gifSetup() {
  frames=4;
  gif = new PImage[frames];
  f=0;
  int i=0;
  while (i<3) {
    i++;
    gif[i]= loadImage ("frame_"+i+"_delay-0.02s.gif");
  }
}
