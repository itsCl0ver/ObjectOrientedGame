class Player{
  
  PVector pos;
  PVector vel;
  PVector acc;
  
  PVector startPos;
  PVector startVel;
  PVector startAcc;
  
  float maxAcc = 0.2;
  float accRate = 0.1;
  float accDecay = 0.75;
  float velDecay = 0.95;
  
  Player(float x_, float y_){
    // save the player's initial states as pvectors so their values can be reset later
    startPos = new PVector(x_, y_);
    startVel = new PVector(0,0);
    startAcc = new PVector(0,0);
    
    // initialize the player's states
    pos = new PVector(startPos.x,startPos.y);
    vel = new PVector(startVel.x,startVel.y);
    acc = new PVector(startAcc.x,startAcc.y);
  }
  
  void display(){
    noStroke();
    fill(225,0,0);
    ellipse(pos.x, pos.y, 20, 20);
    
  }
  
  void update(){
    
    // change the player's acceleration based on keyboard inputs
    if(up == true){
      acc.y -= accRate;
    }
    if(left == true){
      acc.x -= accRate;
    }
    if(down == true){
      acc.y += accRate;
    }
    if(right == true){
      acc.x += accRate;
    }
    // limit the players acc
    acc.x = constrain(acc.x,-maxAcc,maxAcc);
    acc.y = constrain(acc.y,-maxAcc,maxAcc);
    // make acc and vel decay over time
    acc.mult(accDecay);
    vel.mult(velDecay);
    
    // update position
    vel.add(acc);
    pos.add(vel);
    
    // if the player isnt on the map, the game is lost
    if(haveIFallen(pos.x,pos.y,10)){
      restart();
    }
  }
  
  void reset(){
    // function that resets the player to their initial state
    pos = new PVector(startPos.x,startPos.y);
    vel = new PVector(startVel.x,startVel.y);
    acc = new PVector(startAcc.x,startAcc.y);
    
  }
  
}
