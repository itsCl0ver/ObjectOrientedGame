Player player;

boolean up = false;
boolean left = false;
boolean down = false;
boolean right = false;

void setup(){
  size(400,400);
  player = new Player(200,200);
}

void draw(){
  background(55);
  
  player.update();
  
  moveCam(player.pos.x, player.pos.y);
  
  player.display();
  
  noFill();
  stroke(255,0,0);
  strokeWeight(10);
  rect(0,0,width,height);
  
  //popMatrix at the end of draw to revert the translation of the moveCam function that happens near the start of draw
  popMatrix();
  
  noStroke();
  fill(255,0,0);
  ellipse(200,200,10,10);
}

void moveCam(float x_, float y_){
  pushMatrix();
  // translate the entire world so that the player is always at the center of the screen
  translate(200-x_,200-y_);
}

void keyPressed(){
  if(key == 'w'){
    up = true;
  }
  if(key == 'a'){
    left = true;
  }
  if(key == 's'){
    down = true;
  }
  if(key == 'd'){
    right = true;
  }
}
void keyReleased(){
  if(key == 'w'){
    up = false;
  }
  if(key == 'a'){
    left = false;
  }
  if(key == 's'){
    down = false;
  }
  if(key == 'd'){
    right = false;
  }
}
