class Platform{
  
  PVector pos;
  PVector dim;
  
  Platform(float x_, float y_, float wid_, float hei_){
    pos = new PVector(x_,y_);
    dim = new PVector(wid_,hei_);
    // two vectors, one for platform position and one for the width and height of that plaform
    
  }
  
  void display(){
    fill(225,225,225,55);
    stroke(225,0,0);
    strokeWeight(2);
    rect(pos.x,pos.y,dim.x,dim.y);
  }
}
