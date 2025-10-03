void loseScreen(){
  image(lose,0,0,width,height);
  fill(0);
  textFont(font,60);
  text("Are you colorblind?",400,45);
  textFont(font2,100);
  text(""+highScore,400,420);
  noFill();
  //rect(300,735,200,50);
  tact=black;
  tactile(300,500,735,785);
  textFont(font,60);
  fill(tact);
  text("restart",400,775);
  if(score>highScore) highScore=score;
}
