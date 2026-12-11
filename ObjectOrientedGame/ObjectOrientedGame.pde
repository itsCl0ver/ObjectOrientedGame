Player player;

ArrayList<Follower> spirits = new ArrayList<Follower>();

Platform[] platforms = new Platform[21];

boolean up = false;
boolean left = false;
boolean down = false;
boolean right = false;

// boolean variable to essentially activate a debug mode where the player can fly around really fast and the followers can't die
boolean testingMode = false;

void setup(){
  size(400,400);
  player = new Player(350,1550);
  createPlatforms();
  for(int i = 0; i < 5; i ++){
    spirits.add(new Follower(350+random(-15,15),1600+random(-15,15)));
  }
}

void draw(){
  background(55);
  
  player.update();
  // always update player position before moving the camera to prevent camera lag
  
  moveCam(player.pos.x, player.pos.y);
  
  // all display functions for objects in the world go after move cam so that they follow the camera motion
  for(int i = 0; i < platforms.length; i ++){
    platforms[i].display();
  }
  player.display();
  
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
        if(dist(s.pos.x, s.pos.y, b.pos.x, b.pos.y) < 5){
          // if they are too close, make them get gently pushed away from each other
          // declare a pvector that represents the push force
          PVector push = new PVector();
          // make the push pvector point from spirit s to spirit b
          push.x = b.pos.x-s.pos.x;
          push.y = b.pos.y-s.pos.y;
          // set the magnitude of the pushing force so that its strong enough to move them away from each other but weak enough to not overshoot
          push.setMag(1.5*s.maxAcc);
          // apply the push force to spirit b
          b.vel.add(push);
          // reverse the push force
          push.mult(-1);
          // apply the reversed push force to spirit s
          s.vel.add(push);
        }
      }
    }
    // when a spirit falls off the map, remove it
    if(haveIFallen(s.pos.x,s.pos.y,5) == true && testingMode == false){
      spirits.remove(i);
    }
    
  }
  
  // check if at least one spirit is alive
  if(spirits.size() < 1){
    // if there are no more spirits, the player loses
    restart();
  }
  
  //popMatrix at the end of draw to revert the translation of the moveCam function that happens near the start of draw
  popMatrix();
  
}

void restart(){
  // reset the player's states
  player.reset();
  // remove all current spirits
  for(int i = spirits.size()-1; i > -1; i--){
    spirits.remove(i);
  }
  println("after removing", spirits.size());
  // create 5 new spirits
  for(int i = 0; i < 5; i ++){
    spirits.add(new Follower(350+random(-15,15),1600+random(-15,15)));
  }
  println("total",spirits.size());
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

void createPlatforms(){
  // this function creates the objects that containt the parameters of all the platform bounding boxes in the level
  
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
