
color orange=#F04A00;
color redish=#FF2C2C;
color match=#000000;
color Nmatch=#FFFFFF;
color red=#E31B1B;
color tact=#000000;
color white=#FFFFFF;
color Quercitron=#F8C300;
color Zaffre=#0014A8;
color green=#234F1E;
color CaputMortuum=#592720;
color australien=#cc9911;
color deadSalmon=#C4A998;
color drakeNeck=#31668A;
color vermilion=#E73121;
color mauve=#E0AFFF;
color black=#000000;
boolean pressed;
PImage lose;
PImage[] gif;
color [] filler;
String [] ranText;
int mode, frames, f, score, colorChange,name,textColor,coinFlip,speed,colorAmount,highScore;
float ranC1,ranC2,textY,textYc;
PFont font,font2;
void setup() {
  font = loadFont("title.vlw");
  font2 = loadFont("font2.vlw");
  lose = loadImage("Lose.png");
  size(800, 800);
  mode=1;
  textAlign(CENTER);
  gifSetup();
  score=0;
  match=orange;
  Nmatch=redish;
  ranC1=(int)random(1300,2000);
  ranC2=(int)random(700,1200);
  pressed=false;
  speed=100;
  colorAmount=10;
  highScore=1;
  textY=0;
}

void draw() {
  println(frameCount);
  if (mode==1) {
    menu();
    button();
    frameCount=0;
    name=textColor;
    speed=100;
  }
  if (mode==2) game();
  if (mode==3) {
    background(255);
    loseScreen();
  }
  if(mode==4) {
    mode=1;
    score=0;
  }
}

void mouseReleased() {
  if (mode==1) mode(300, 500, 450, 515);
  if(mode==3) mode(300,500,735,785);
  //MATCH & NOMATCH
  scoreUp();
}

void tactile(int x, int x2, int y, int y2) {
  if (mouseX>x && mouseX<x2 && mouseY>y && mouseY<y2) tact=white;
}

void mode(int x, int x2, int y, int y2) {
  if (mouseX>x && mouseX<x2 && mouseY>y && mouseX<y2) {
    mode++;
    background(230);
  }
}
