// pimage variables for all the elements
PImage bg;
PImage spi;
PImage guide;
PImage rock;
PImage plat;
PImage exit;

Player player;

ArrayList<Follower> spirits = new ArrayList<Follower>();
int initialSpirits = 10;

Platform[] platforms = new Platform[21];

Enemy[] enemies = new Enemy[14];

boolean up = false;
boolean left = false;
boolean down = false;
boolean right = false;

boolean end = true;
float endTime = 0;
boolean win = false;
// variable that says if the start screen should be shown
boolean start = true;

// boolean variable to essentially activate a debug mode where the player can fly around really fast and the followers can't die
boolean testingMode = false;

void setup(){
  size(400,400);
  player = new Player(350,1550);
  createPlatforms();
  for(int i = 0; i < initialSpirits; i ++){
    spirits.add(new Follower(350+random(-15,15),1600+random(-15,15)));
  }
  createEnemies();
  
  // loading in all the pimages
  bg = loadImage("swirlyBG.png");
  spi = loadImage("spiritSprite.png");
  guide = loadImage("spiritGuide.png");
  rock = loadImage("rock.png");
  plat = loadImage("platform.png");
  exit = loadImage("winZone.png");
  
}

void draw(){
  background(55);
  
  // only run the game if end is not true
  if(!end){
  player.update();
  // always update player position before moving the camera to prevent camera lag
  
  moveCam(player.pos.x, player.pos.y);
  
  // all display functions for objects in the world go after move cam so that they follow the camera motion
  // display the background
  image(bg,0,0);
  // display all the platforms
  drawPlatforms();
  // display the win platform 600,300,200,200
  image(exit,668,384,64,32);
  // display all the enemies
  for(int i = 0; i < enemies.length; i ++){
    enemies[i].display();
    enemies[i].update();
  }
  player.display();
  
  // make the player bounce off of enemies
  for(int i = 0; i < enemies.length; i ++){
    if(dist(player.pos.x,player.pos.y,enemies[i].pos.x,enemies[i].pos.y) < 25){
      // if touching an enemy, the player is knocked away
      PVector bounce = new PVector();
      bounce.x = player.pos.x-enemies[i].pos.x;
      bounce.y = player.pos.y-enemies[i].pos.y;
      bounce.setMag(1.5);
      player.vel.add(bounce);
    }
  }
  
  for(int i = 0; i < spirits.size(); i ++){
    Follower s = spirits.get(i);
    // display and move the spirit
    s.display();
    s.update(player.pos);
    
    // for loop to check if the spirit is too close to another spirit
    for(int j = 0; j < spirits.size(); j ++){
      // if spirit i is the same as spirit j, dont do the check
      if(j != i){
        Follower b = spirits.get(j);
        // check if the two spirits are too close
        if(dist(s.pos.x, s.pos.y, b.pos.x, b.pos.y) < 10){
          // if they are too close, make them get gently pushed away from each other
          // declare a pvector that represents the push force
          PVector push = new PVector();
          // make the push pvector point from spirit s to spirit b
          push.x = b.pos.x-s.pos.x;
          push.y = b.pos.y-s.pos.y;
          // set the magnitude of the pushing force so that its strong enough to move them away from each other but weak enough to not overshoot
          push.setMag(s.maxAcc);
          // apply the push force to spirit b
          b.vel.add(push);
          // reverse the push force
          push.mult(-1);
          // apply the reversed push force to spirit s
          s.vel.add(push);
        }
      }
    }
    // collision push back for when a spirit is too close to the player
    if(dist(s.pos.x, s.pos.y, player.pos.x, player.pos.y) < 15){
      // declaring a push force pvector
      PVector push = new PVector();
      // make the pvector point away from the player
      push.x = s.pos.x-player.pos.x;
      push.y = s.pos.y-player.pos.y;
      // set the magnitude of the push force
      push.setMag(s.maxAcc);
      // apply the push force to the spirit
      s.vel.add(push);
    }
    // when a spirit falls off the map, remove it
    if(haveIFallen(s.pos.x,s.pos.y,5) == true && testingMode == false){
      spirits.remove(i);
    }
    // check this spirit with all enemies
    for(int j = 0; j < enemies.length; j ++){
      if(dist(s.pos.x,s.pos.y,enemies[j].pos.x,enemies[j].pos.y) < 20){
        // if touching an enemy, the spirit is knocked away
        PVector bounce = new PVector();
        bounce.x = s.pos.x-enemies[j].pos.x;
        bounce.y = s.pos.y-enemies[j].pos.y;
        bounce.setMag(1.5);
        s.vel.add(bounce);
      }
    }
    // check if a spirit has reached the goal
    if(dist(s.pos.x,s.pos.y,700,400) < 40){
      win = true;
      end = true;
    }
    
  }
  
  // check if at least one spirit is alive
  if(spirits.size() < 1){
    // if there are no more spirits, the player loses
    end = true;
  }
  
  //popMatrix at the end of draw to revert the translation of the moveCam function that happens near the start of draw
  popMatrix();
  
  // timer so that when the game ends, theres a slight delay before you can retry to prevent instantly resetting
  endTime = millis();
  }
  if(end){
    if(!win){
      // draw the lose screen
      background(105,25,25);
      image(rock,100,100,200,200);
    }
    else{
      // draw the win screen
      background(55,105,25);
      image(spi,100,100,200,200);
    }
    if(start){
      background(55);
      image(guide,100,100,200,200);
    }
    textSize(30);
    fill(255);
    text("Press any Key to Play",75,350);
  }
}

void restart(){
  // reset the player's states
  player.reset();
  // remove all current spirits
  for(int i = spirits.size()-1; i > -1; i--){
    spirits.remove(i);
  }
  // create a new set of spirits
  for(int i = 0; i < initialSpirits; i ++){
    spirits.add(new Follower(350+random(-15,15),1600+random(-15,15)));
  }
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

void drawPlatforms(){
  for(int i = 0; i < platforms.length; i ++){
    platforms[i].display();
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
  enemies[5] = new Enemy(1525,1325,true,1425,1325,1625,1325, new PVector(1.5,0));
  enemies[6] = new Enemy(1525,1425,true,1425,1425,1625,1425, new PVector(-1.5,0));
  
  // area 2 enemies
  enemies[7] = new Enemy(1275,1175,false,0,0,0,0,new PVector(0,0));
  enemies[8] = new Enemy(1775,1175,false,0,0,0,0,new PVector(0,0));
  enemies[9] = new Enemy(1275,675,false,0,0,0,0,new PVector(0,0));
  enemies[10] = new Enemy(1775,675,false,0,0,0,0,new PVector(0,0));
  
  // area 3 enemies
  enemies[11] = new Enemy(1300,380,true,1300,480,1300,280, new PVector(0,-1.5));
  enemies[12] = new Enemy(1100,410,true,1100,510,1100,310, new PVector(0,1.5));
  enemies[13] = new Enemy(900,380,true,900,480,900,280, new PVector(0,-1.5));
  
  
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
  platforms[8] = new Platform(750,1100,500,40);
  // path to area 2
  platforms[9] = new Platform(1450,1200,150,550);
  
  // platforms for area 2
  // big ring
  platforms[10] = new Platform(1250,1100,550,100);// bottom
  platforms[11] = new Platform(1250,750,100,350);// left
  platforms[12] = new Platform(1250,650,550,100);// top
  platforms[13] = new Platform(1700,750,100,350);// right
  // thin shortcut 2
  platforms[14] = new Platform(1505,750,40,350);
  
  // platforms for area 3
  platforms[15] = new Platform(1450,445,150,205);
  // 4 square bridge #2 the epic sequel, but this time a little thinner :o
  platforms[16] = new Platform(1400,375,200,70);
  platforms[17] = new Platform(1200,345,200,70);
  platforms[18] = new Platform(1000,375,200,70);
  platforms[19] = new Platform(800,345,200,70);
  // end platform
  platforms[20] = new Platform(600,300,200,200);
  
}

// key press variables that are used to detect if a key is currently held down
void keyPressed(){
  if(!end){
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
  else if(millis() > endTime+500){
    end = false;
    restart();
    if(start){
      start = false;
    }
    win = false;
  }
}
void keyReleased(){
  if(!end){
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
}
