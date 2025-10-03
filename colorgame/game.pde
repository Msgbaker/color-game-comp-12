void game() {
  design();
  ////
  GameSetup();
  ////
  scores();
  ////
  fun();
}

void scores() {
  if(pressed==false && frameCount==(speed-1)) mode=3;
  fill(255);
  text(""+score, width/2, 100);
}

void GameSetup(){
  colorSetup();
  textSetup();
  wordGen();
}

void colorSetup(){
  //colors
  filler = new color[colorAmount];
  filler[0] = green;//
  filler[1] = Zaffre;//blue
  filler[2] = Quercitron;//yellow
  filler[3] = CaputMortuum;//brown
  filler[4] = australien;//gold
  filler[5] = deadSalmon;//light brown
  filler[6] = drakeNeck;// blueish thingy
  filler[7] = vermilion;//red
  filler[8] = mauve;//lavender
  filler[9] = white;
}

void textSetup(){
  //text
  ranText = new String[colorAmount];
  ranText[0] = "GREEN";
  ranText[1] = "Zaffre";
  ranText[2] = "Quercitron";
  ranText[3] = "Caput Mortuum";  
  ranText[4] = "Australien";
  ranText[5] = "Dead Salmon";
  ranText[6] = "Drake's-Neck";
  ranText[7] = "Vermilion";
  ranText[8] = "Mauve";
  ranText[9] = "wHiTe";
}

void wordGen(){
  int frames=0;
  frames=frameCount%speed;
  if(frames==0){
    name=(int)random(0,colorAmount);
    coinFlip=(int)random(0,2);
    pressed=false;
    frameCount=0;
    textY=0;
  }
  if(coinFlip==1 && frames==0) textColor=(int)random(0,colorAmount); else if (coinFlip==0) textColor=name;
  fill(filler[name]);
  text(ranText[textColor],400,0+textY);  
  textY+=textYc;
  textYc=map(speed,100,50,10,30);
}

void fun(){
  colorChange++;
  if (colorChange%ranC1==0) {
    match=redish;
    Nmatch=orange;
  } else if(colorChange%ranC2==0){
    Nmatch=redish;
    match=orange;
  } 
}

void design(){
  //match
  fill(match);
  rect(0, 0, width/2, height);
  fill(Nmatch);
  text("MATCH", 200, 100);
  //no match
  fill(Nmatch);
  rect(width/2, 0, width/2, height);
  fill(match);
  text("NO MATCH", 600, 100);
}

void scoreUp(){
  pressed=true;
  if(score%5==0 && score>=5 && speed>50) speed-=10;
  if(mouseX<width/2 && textColor==name && mode==2) {
    score++;
    frameCount=(speed-1);
  } else if(mode==2 && textColor==name && score>1)mode=3;
  //NOMATCH
  if(mouseX>width/2 && textColor!=name && mode==2) {
    score++;
    frameCount=(speed-1);
  } else if(mode==2 && textColor!=name)mode=3;  
}
