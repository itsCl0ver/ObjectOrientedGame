class Player{
  
  PVector pos;
  PVector vel;
  PVector acc;
  
  float startX;
  float startY;
  
  float maxAcc = 0.2;
  float accRate = 0.1;
  float accDecay = 0.75;
  float velDecay = 0.95;
  
  Player(float x_, float y_){
    pos = new PVector(x_, y_);
    vel = new PVector();
    acc = new PVector();
    
    // save the player's initial position as variables so their position can be reset later
    startX = x_;
    startY = y_;
    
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
      lose();
    }
  }
  
  void reset(){
    // function that resets the player to their initial state
    pos = new PVector(startX,startY);
    vel = new PVector();
    acc = new PVector();
    
  }
  
}
