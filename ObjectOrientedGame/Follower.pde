class Follower{
  
  PVector pos;
  PVector vel;
  PVector acc;
  
  float followSpeed = 0.1;
  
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
    acc.x = target.x-pos.x;
    acc.y = target.y-pos.y;
    acc.setMag(followSpeed);
    
    vel.add(acc);
    pos.add(vel);
  }
  
}
