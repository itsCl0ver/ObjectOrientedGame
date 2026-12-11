class Enemy{
  
  PVector pos;
  PVector vel;
  
  PVector destA;
  PVector destB;
  
  boolean move;
  
  Enemy(float x_, float y_, boolean move_, float ax_, float ay_, float bx_, float by_, PVector vel_){
    pos = new PVector(x_, y_);
    vel = new PVector();
    
    // the move_ parameters tells the enemy if it is a stationary or a moving enemy
    move = move_;
    // if its a moving enemy, set its two destination values and make it start moving
    if(move){
      destA = new PVector(ax_, ay_);
      destB = new PVector(bx_, by_);
      vel = new PVector(vel_.x, vel_.y);
    }
    
  }
  
  void display(){
    image(rock,pos.x-15,pos.y-15);
    if(move){
      fill(225,0,0,55);
      noStroke();
      ellipse(pos.x,pos.y,30,30);
    }
  }
  
  void update(){
    // this function will only be called for the moving enemies. the stationary ones will not use any of this code
    if(move){
      pos.add(vel);
      // check if the enemy has passed a destination point
      if(pos.x < destA.x || pos.x > destB.x || pos.y < destB.y || pos.y > destA.y){
        // make it turn around when reaching a destination
        vel.mult(-1);
      }
    }
  }
  
}
