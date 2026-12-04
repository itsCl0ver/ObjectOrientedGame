class Player{
  
  PVector pos;
  PVector vel;
  PVector acc;
  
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
    acc.x = constrain(acc.x,-0.2,0.2);
    acc.y = constrain(acc.y,-0.2,0.2);
    acc.mult(0.75);
    vel.mult(0.95);
    
    vel.add(acc);
    pos.add(vel);
  }
  
}
