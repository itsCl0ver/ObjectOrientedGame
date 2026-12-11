class Follower{
  
  PVector pos;
  PVector vel;
  PVector acc;
  
  float maxAcc = 0.2;
  float accRate;
  float accDecay = 0.75;
  float velDecay = 0.95;
  
  Follower(float x_, float y_){
    pos = new PVector(x_,y_);
    vel = new PVector();
    acc = new PVector();
    
  }
  
  void display(){
    fill(0,0,225);
    ellipse(pos.x,pos.y,10,10);
  }
  
  void update(PVector target){
    accRate = dist(pos.x,pos.y,target.x,target.y);
    accRate = map(accRate,-100,100,-0.2,0.2);
    acc.x = target.x-pos.x;
    acc.y = target.y-pos.y;
    acc.setMag(accRate);
    
    acc.mult(accDecay);
    if(dist(pos.x,pos.y,target.x,target.y) < 50){
      acc.setMag(0);
    }
    vel.mult(velDecay);
    
    
    vel.add(acc);
    pos.add(vel);
    
  }
  
}
