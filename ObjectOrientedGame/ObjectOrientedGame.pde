Player player;

Platform[] platforms = new Platform[21];

boolean up = false;
boolean left = false;
boolean down = false;
boolean right = false;

void setup(){
  size(400,400);
  player = new Player(350,1600);
  createPlatforms();
}

void draw(){
  background(55);
  
  player.update();
  // always update player position before moving the camera to prevent camera lag
  
  moveCam(player.pos.x, player.pos.y);
  
  // all display functions for objects in the world go after move cam so that they follow the camera motion
  for(int i = 0; i < 8; i ++){
    platforms[i].display();
  }
  player.display();
  
  //popMatrix at the end of draw to revert the translation of the moveCam function that happens near the start of draw
  popMatrix();
  
}

void moveCam(float x_, float y_){
  // this function makes the "camera" move to a position set with the parameters x_ and y_
  
  pushMatrix();
  // translate the entire world so that the player is always at the center of the screen
  translate(200-x_,200-y_);
  // the initial pos of the player is 200 200, but the origin/anchor point of the sketch is at 0 0
  // side note: feels very weird to subtract player pos as it makes my brain think im making the camera move the opposite direction of the player, but in reality it makes them move the same direction
  
}

void createPlatforms(){
  // this function creates the objects that containt the parameters of all the platform bounding boxes in the level
  
  platforms[0] = new Platform(250,1500,200,200);
  platforms[1] = new Platform(275,1200,150,300);
  platforms[2] = new Platform(250,1050,400,150);
  platforms[3] = new Platform(650,1050,100,350);
  platforms[4] = new Platform(650,1400,200,200);
  platforms[5] = new Platform(850,1500,200,200);
  platforms[6] = new Platform(1050,1400,200,200);
  platforms[7] = new Platform(1250,1500,200,200);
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
