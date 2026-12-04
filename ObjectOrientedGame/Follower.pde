class Follower{
  
  PVector pos;
  PVector vel;
  PVector acc;
  
  Follower(float x_, float y_){
    pos = new PVector(x_,y_);
    vel = new PVector();
    acc = new PVector();
    
  }
  
  void display(){
    fill(0,0,225);
    ellipse(pos.x,pos.y,10,10);
  }
  
  void update(){
  }
  
}
