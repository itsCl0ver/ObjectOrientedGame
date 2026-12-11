Player player;

Platform[] platforms = new Platform[21];

Enemy[] enemies = new Enemy[14];

boolean up = false;
boolean left = false;
boolean down = false;
boolean right = false;

void setup(){
  size(800,800);
  player = new Player(350,1600);
  createPlatforms();
  createEnemies();
}

void draw(){
  background(55);
  
  player.update();
  // always update player position before moving the camera to prevent camera lag
  
  moveCam(player.pos.x, player.pos.y);
  
  // all display functions for objects in the world go after move cam so that they follow the camera motion
  // display all the platforms
  for(int i = 0; i < platforms.length; i ++){
    platforms[i].display();
  }
  // display all the enemies
  for(int i = 0; i < enemies.length; i ++){
    enemies[i].display();
    enemies[i].update();
  }
  player.display();
  
  //popMatrix at the end of draw to revert the translation of the moveCam function that happens near the start of draw
  popMatrix();
  
}

void moveCam(float x_, float y_){
  // this function makes the "camera" move to a position set with the parameters x_ and y_
  
  pushMatrix();
  // translate the entire world so that the player is always at the center of the screen
  translate((width/2)-x_,(height/2)-y_);
  // the initial pos of the player is 200 200, but the origin/anchor point of the sketch is at 0 0
  // side note: feels very weird to subtract player pos as it makes my brain think im making the camera move the opposite direction of the player, but in reality it makes them move the same direction
  
}

boolean haveIFallen(float x_, float y_, float coyote){
  // x_ is the x pos of the object being checked
  // y_ is the y pos of the object being checked
  // coyote is an extra value added to the detection to make the check more forgiving if the object happens to only be a little off so that the game feels more fair
  // the coyote variable named after the mechanic of "coyote time" used in many platformers. technically not an accurate name but it gets the idea across
  
  boolean onAPlatform = false;// temporary variable used in the for loop
  
  for(int i = 0; i < platforms.length; i ++){
    // this if statement checks if the object is on a platform
    // if the object is on at least one platform, the onAPlatform variable will be true after the for loop is done
    if(x_ > platforms[i].pos.x-coyote 
    && x_ < platforms[i].pos.x+platforms[i].dim.x+coyote 
    && y_ > platforms[i].pos.y-coyote 
    && y_ < platforms[i].pos.y+platforms[i].dim.y+coyote){
      onAPlatform = true;
    }
  }
  // after the for loop checks if the object is on a platform, we return true of false based on the result
  if(onAPlatform){
    return false;
  }
  else{
    return true;
  }
  
}

void createEnemies(){
  // this functions creates all of the enemy objects in the level
  
  // area 1 enemies
  // first enemy
  enemies[0] = new Enemy(500,1125,false,0,0,0,0,new PVector(0,0));
  // four square bridge enemies
  enemies[1] = new Enemy(750,1500,false,0,0,0,0,new PVector(0,0));
  enemies[2] = new Enemy(950,1600,false,0,0,0,0,new PVector(0,0));
  enemies[3] = new Enemy(1150,1500,false,0,0,0,0,new PVector(0,0));
  enemies[4] = new Enemy(1350,1600,false,0,0,0,0,new PVector(0,0));
  // bridge first moving enemy
  enemies[5] = new Enemy(1525,1325,true,1425,1325,1625,1325, new PVector(3,0));
  enemies[6] = new Enemy(1525,1425,true,1425,1425,1625,1425, new PVector(-3,0));
  
  // area 2 enemies
  enemies[7] = new Enemy(1275,1175,false,0,0,0,0,new PVector(0,0));
  enemies[8] = new Enemy(1775,1175,false,0,0,0,0,new PVector(0,0));
  enemies[9] = new Enemy(1275,675,false,0,0,0,0,new PVector(0,0));
  enemies[10] = new Enemy(1775,675,false,0,0,0,0,new PVector(0,0));
  
  // area 3 enemies
  enemies[11] = new Enemy(1300,400,true,1300,500,1300,300, new PVector(0,-3));
  enemies[12] = new Enemy(1100,450,true,1100,550,1100,350, new PVector(0,3));
  enemies[13] = new Enemy(900,400,true,900,500,900,300, new PVector(0,-3));
  
  
}

void createPlatforms(){
  // this function creates the objects that contain the parameters of all the platform bounding boxes in the level
  
  // platforms for area 1
  // start platform
  platforms[0] = new Platform(250,1500,200,200);
  // U turn section
  platforms[1] = new Platform(275,1200,150,300);
  platforms[2] = new Platform(250,1050,400,150);
  platforms[3] = new Platform(650,1050,100,350);
  // four square bridge
  platforms[4] = new Platform(650,1400,200,200);
  platforms[5] = new Platform(850,1500,200,200);
  platforms[6] = new Platform(1050,1400,200,200);
  platforms[7] = new Platform(1250,1500,200,200);
  // thin shortcut
  platforms[8] = new Platform(750,1100,500,50);
  // path to area 2
  platforms[9] = new Platform(1450,1200,150,550);
  
  // platforms for area 2
  // big ring
  platforms[10] = new Platform(1250,1100,550,100);// bottom
  platforms[11] = new Platform(1250,750,100,350);// left
  platforms[12] = new Platform(1250,650,550,100);// top
  platforms[13] = new Platform(1700,750,100,350);// right
  // thin shortcut 2
  platforms[14] = new Platform(1500,750,50,350);
  
  // platforms for area 3
  platforms[15] = new Platform(1450,500,150,150);
  // 4 square bridge #2 the epic sequel, but this time a little thinner :o
  platforms[16] = new Platform(1400,400,200,100);
  platforms[17] = new Platform(1200,350,200,100);
  platforms[18] = new Platform(1000,400,200,100);
  platforms[19] = new Platform(800,350,200,100);
  // end platform
  platforms[20] = new Platform(600,300,200,200);
  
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
