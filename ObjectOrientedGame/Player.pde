class Player{
  
  PVector pos;
  PVector vel;
  PVector acc;
  
  float maxAcc = 0.5;
  float accRate = 0.2;
  float AccDecay = 0.75;
  float velDecay = 0.95;
  
  Player(float x_, float y_){
    pos = new PVector(x_, y_);
    vel = new PVector();
    acc = new PVector();
    
  }
  
  void display(){
    noStroke();
    fill(0,225,0);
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
    /*
    if(haveIFallen(pos.x,pos.y,10)){
      pos.x = 350;
      pos.y = 1600;
    }
    */
    
  }
  
}
