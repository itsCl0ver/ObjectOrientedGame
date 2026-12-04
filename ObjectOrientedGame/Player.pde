class Player{
  
  PVector pos;
  PVector vel;
  PVector acc;
  
  float maxAcc = 0.2;
  float accRate = 0.1;
  float AccDecay = 0.75;
  float velDecay = 0.95;
  
  boolean deadTest = false; // TESTING VARIABLE PLEASE REMOVE
  
  Player(float x_, float y_){
    pos = new PVector(x_, y_);
    vel = new PVector();
    acc = new PVector();
    
  }
  
  void display(){
    noStroke();
    fill(225,0,0);
    if(deadTest == true){
      fill(0,0,225);
    }
    ellipse(pos.x, pos.y, 20, 20);
    
  }
  
  void update(){
    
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
    acc.x = constrain(acc.x,-maxAcc,maxAcc);
    acc.y = constrain(acc.y,-maxAcc,maxAcc);
    acc.mult(AccDecay);
    vel.mult(velDecay);
    
    vel.add(acc);
    pos.add(vel);
    
    if(haveIFallen(pos.x,pos.y,5)){
      deadTest = true; // TESTING VARIABLE PLEASE REMOVE
    }
    
  }
  
}
