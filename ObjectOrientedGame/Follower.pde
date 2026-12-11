class Follower{
  
  PVector pos;
  PVector vel;
  PVector acc;
  
  float maxAcc = 0.2;
  float accRate;
  float accDecay = 0.75;
  float velDecay = 0.95;
  
  Follower(float x_, float y_){
    pos = new PVector(x_, y_);
    vel = new PVector();
    acc = new PVector();
    
  }
  
  void display(){
    fill(0,0,225);
    ellipse(pos.x,pos.y,10,10);
  }
  
  void update(PVector target){
    // these functions make the follower object accelerate faster when further from their target
    accRate = dist(pos.x,pos.y,target.x,target.y);
    accRate = map(accRate,-100,100,-0.2,0.2);
    // make the acceleration point towards the target
    acc.x = target.x-pos.x;
    acc.y = target.y-pos.y;
    // set acceleration to the rate gotten from the earlier function
    acc.setMag(accRate);
    
    // make acceleration get closer to 0 over time
    acc.mult(accDecay);
    // when the follower is very close to their target, they rapidly slow down
    if(dist(pos.x,pos.y,target.x,target.y) < 50){
      acc.setMag(0);
    }
    // make velocity decay over time
    vel.mult(velDecay);
    
    // update current position based on acceleration and velocity
    vel.add(acc);
    pos.add(vel);
    
  }
  
}
