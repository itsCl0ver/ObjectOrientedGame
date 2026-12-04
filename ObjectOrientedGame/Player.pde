class Player{
  
  PVector pos;
  PVector vel;
  PVector acc;
  
  float maxAcc = 0.8;
  float AccDecay = 0.75;
  float velDecay = 0.95;
  
  Player(float x_, float y_){
    pos = new PVector(x_, y_);
    vel = new PVector();
    acc = new PVector();
    
  }
  
  void display(){
    noStroke();
    fill(225,0,0);
    ellipse(pos.x, pos.y, 20, 20);
    
  }
  
  void update(){
    
    if(up == true){
      acc.y -= 0.1;
    }
    if(left == true){
      acc.x -= 0.1;
    }
    if(down == true){
      acc.y += 0.1;
    }
    if(right == true){
      acc.x += 0.1;
    }
    acc.x = constrain(acc.x,-maxAcc,maxAcc);
    acc.y = constrain(acc.y,-maxAcc,maxAcc);
    acc.mult(AccDecay);
    vel.mult(velDecay);
    
    vel.add(acc);
    pos.add(vel);
  }
  
}
